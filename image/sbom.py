"""Writes the CycloneDX 1.6 SBOM of the SD card image to stdout.

Usage: python3 sbom.py <work folder of the assemble stage> <zip>

Components with scope "required" are on the SD card: Alpine packages, kernel, U-Boot,
FSBL, initramfs, server checkout, bitfiles. Components with scope "excluded" only built
the image: container images, Debian packages, Python packages, compilers, bootgen.
The pinned versions come from the environment (the ARGs of image/Dockerfile); the
timestamp is SOURCE_DATE_EPOCH, the commit time.
"""
import datetime
import hashlib
import json
import os
import re
import sys
from pathlib import Path

work = Path(sys.argv[1])
zip_path = Path(sys.argv[2])
env = os.environ


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()


def hashes(value):
    return [{"alg": "SHA-256", "content": value}]


def component(type_, name, version, purl, scope, *, license=None, sha=None,
              url=None, url_sha=None, description=None):
    c = {"type": type_, "name": name, "version": version, "purl": purl, "scope": scope,
         "bom-ref": purl}
    if description:
        c["description"] = description
    if license:
        c["licenses"] = [{"expression": license}]
    if sha:
        c["hashes"] = hashes(sha)
    if url:
        ref = {"type": "distribution", "url": url}
        if url_sha:
            ref["hashes"] = hashes(url_sha)
        c["externalReferences"] = [ref]
    return c


def github(owner, repo, commit, scope, type_="library", license=None, description=None):
    return component(type_, repo, commit, f"pkg:github/{owner}/{repo}@{commit}", scope,
                     license=license, url=f"https://github.com/{owner}/{repo}/tree/{commit}",
                     description=description)


def image_ref(ref):
    """'name:tag@sha256:digest' -> purl of the OCI image."""
    m = re.fullmatch(r"(?:(?P<repo>[^:@]+/))?(?P<name>[^/:@]+):(?P<tag>[^@]+)@(?P<digest>sha256:[0-9a-f]{64})", ref)
    if not m:
        raise ValueError(f"image reference without tag and digest: {ref}")
    repo = (m["repo"] or "library/").rstrip("/")
    return m["name"], m["tag"], (f"pkg:oci/{m['name']}@{m['digest'].replace(':', '%3A')}"
                                 f"?repository_url=docker.io/{repo}/{m['name']}&tag={m['tag']}")


components = []

# --- on the SD card -------------------------------------------------------------------
alpine = env["ALPINE_BRANCH"]
cache = {}
for line in (work / "rootfs/cache.sha256").read_text().splitlines():
    digest, name = line.split(maxsplit=1)
    m = re.fullmatch(r"(.+)\.[0-9a-f]{8}\.apk", name)
    if not m:
        raise ValueError(f"unexpected cache file name: {name}")
    cache[m[1]] = digest
# Packages without files (metapackages); build_root.sh checked that only these are missing.
not_cached = set((work / "rootfs/apk-not-cached.txt").read_text().split())
apk_line = re.compile(r"(?P<pkg>\S+) (?P<arch>\S+) \{(?P<origin>[^}]*)\} \((?P<license>[^)]*)\) \[installed\]")
for line in (work / "rootfs/apk-installed.txt").read_text().splitlines():
    m = apk_line.fullmatch(line)
    if not m:
        raise ValueError(f"unexpected line of apk list: {line}")
    name, ver, rel = m["pkg"].rsplit("-", 2)
    version = f"{ver}-{rel}"
    if m["pkg"] not in cache and m["pkg"] not in not_cached:
        raise ValueError(f"{m['pkg']} is installed but not in the SD card's package cache")
    c = component("library", name, version,
                  f"pkg:apk/alpine/{name}@{version}?arch={m['arch']}&distro=alpine-{alpine}",
                  "required", license=m["license"], sha=cache.get(m["pkg"]))
    c["properties"] = [{"name": "alpine:origin", "value": m["origin"]}]
    if m["pkg"] in not_cached:
        c["properties"].append({"name": "alpine:metapackage", "value": "no files, not in the SD card's package cache"})
    components.append(c)

components.append(component(
    "operating-system", "linux", env["LINUX_VERSION"],
    f"pkg:generic/linux@{env['LINUX_VERSION']}", "required", license="GPL-2.0-only",
    url=f"https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-{env['LINUX_VERSION']}.tar.xz",
    url_sha=env["LINUX_SHA256"],
    description=f"kernel.org Linux, built as {(work / 'kernel/kernelrelease').read_text().strip()}"))
components.append(github("pavel-demin", "red-pitaya-notes", env["RPN_COMMIT"], "required",
                         type_="file", license="MIT",
                         description="kernel patches, /dev/xdevcfg and /dev/cma drivers, kernel config"))
components.append(component(
    "firmware", "u-boot", env["UBOOT_VERSION"], f"pkg:generic/u-boot@{env['UBOOT_VERSION']}",
    "required", license="GPL-2.0-or-later",
    url=f"https://source.denx.de/u-boot/u-boot/-/archive/v{env['UBOOT_VERSION']}/u-boot-v{env['UBOOT_VERSION']}.tar.gz",
    url_sha=env["UBOOT_SHA256"]))
components.append(github("Xilinx", "embeddedsw", env["EMBEDDEDSW_COMMIT"], "required",
                         type_="firmware", description="FSBL sources"))
components.append(component(
    "file", "alpine-uboot", env["ALPINE_UBOOT_VERSION"],
    f"pkg:generic/alpine-uboot@{env['ALPINE_UBOOT_VERSION']}?arch=armv7", "required",
    url=f"https://dl-cdn.alpinelinux.org/alpine/v{alpine}/releases/armv7/alpine-uboot-{env['ALPINE_UBOOT_VERSION']}-armv7.tar.gz",
    url_sha=env["ALPINE_UBOOT_SHA256"], description="source of the initramfs"))

commit = (work / "source/commit").read_text().strip()
components.append(github("IBIResearch", "RedPitayaDAQServer", commit, "required",
                         type_="application", license="MIT",
                         description="server checkout in apps/RedPitayaDAQServer"))
upstream = {"libs/scpi-parser": ("j123b567", "scpi-parser", "BSD-2-Clause")}
for line in (work / "source/submodules.txt").read_text().splitlines():
    path, sub_commit = line.split()
    if path not in upstream:
        raise ValueError(f"submodule without SBOM entry: {path}")
    owner, repo, lic = upstream[path]
    components.append(github(owner, repo, sub_commit, "required", license=lic))
for line in (work / "source/bitfiles.sha256").read_text().splitlines():
    digest, name = line.split(maxsplit=1)
    components.append(component("firmware", name, commit[:7], f"pkg:generic/{name}?commit={commit}",
                                "required", sha=digest, description="FPGA bitfile"))

# --- build only -----------------------------------------------------------------------
for var in ("DEBIAN_IMAGE", "ALPINE_IMAGE"):
    name, tag, purl = image_ref(env[var])
    components.append(component("container", name, tag, purl, "excluded"))
debian_major = env["DEBIAN_IMAGE"].split(":")[1].split("-")[0]
for line in (work / "dpkg.txt").read_text().splitlines():
    name, version, arch = line.split()
    components.append(component(
        "library", name, version, f"pkg:deb/debian/{name}@{version}?arch={arch}&distro=debian-{debian_major}",
        "excluded"))
for pkg in json.loads((work / "pip.json").read_text()):
    if pkg["name"] == "lopper":
        continue  # listed by commit below
    components.append(component("library", pkg["name"], pkg["version"],
                                f"pkg:pypi/{pkg['name'].lower()}@{pkg['version']}", "excluded"))
components.append(github("Xilinx", "lopper", env["LOPPER_COMMIT"], "excluded", type_="application"))
components.append(github("Xilinx", "bootgen", env["BOOTGEN_COMMIT"], "excluded", type_="application"))
arm = env["ARM_GNU_VERSION"]
components.append(component(
    "application", "arm-gnu-toolchain-arm-none-eabi", arm,
    f"pkg:generic/arm-gnu-toolchain-arm-none-eabi@{arm}", "excluded",
    url=f"https://developer.arm.com/-/media/Files/downloads/gnu/{arm}/binrel/arm-gnu-toolchain-{arm}-x86_64-arm-none-eabi.tar.xz",
    url_sha=env["ARM_GNU_SHA256"]))

refs = [c["bom-ref"] for c in components]
duplicates = {r for r in refs if refs.count(r) > 1}
if duplicates:
    raise ValueError(f"duplicate SBOM entries: {sorted(duplicates)}")

bom = {
    "bomFormat": "CycloneDX",
    "specVersion": "1.6",
    "version": 1,
    "metadata": {
        "timestamp": datetime.datetime.fromtimestamp(
            int(env["SOURCE_DATE_EPOCH"]), datetime.timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ"),
        "component": {
            "type": "firmware",
            "name": zip_path.name,
            "version": commit,
            "bom-ref": zip_path.name,
            "hashes": hashes(sha256(zip_path)),
            "properties": [
                {"name": "debian:snapshot", "value": env["DEBIAN_SNAPSHOT"]},
                {"name": "alpine:branch", "value": alpine},
            ],
        },
    },
    "components": sorted(components, key=lambda c: (c["scope"], c["type"], c["name"])),
}
json.dump(bom, sys.stdout, indent=2)
sys.stdout.write("\n")
