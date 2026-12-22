using RedPitayaDAQServer, Documenter, DocumenterVitepress

makedocs(
    format = DocumenterVitepress.MarkdownVitepress(
        repo = "github.com/IBIResearch/RedPitayaDAQServer",
        devbranch = "master",
        devurl = "dev",
    ),
    modules = [RedPitayaDAQServer],
    sitename = "RedPitayaDAQServer",
    authors = "Tobias Knopp, Niklas Hackelberg, Jonas Schumacher, Matthias Gräser, Justin Ackers",
    pages = [
        "Home" => "index.md",
        "User Guide" => [
            "Installation" => "installation.md",
            "Measuring Signals" => "acquisition.md",
            "Generating Signals" => "generation.md",
            "Calibration" => "calibration.md",
            "Cluster" => "cluster.md",
            "Pins and Connectors" => "connections.md",
            "Function Reference" => "client.md",
        ],
        "Examples" => [
            "Simple" => "examples/simple.md",
            "Waveforms" => "examples/waveforms.md",
            "Chirp" => "examples/chirp.md",
            "Complex Amplitude" => "examples/complexAmplitude.md",
            "Ramping" => "examples/ramping.md",
            "Sequence" => "examples/sequence.md",
            "Sequence with Several Channels" => "examples/sequenceMultiChannel.md",
            "Sequence Ramping" => "examples/seqRamping.md",
            "Resync" => "examples/resync.md",
            "Cluster" => "examples/cluster.md",
            "Batch" => "examples/batch.md",
            "Continuous Acquisition" => "examples/producerConsumer.md",
        ],
        "Developer Guide" => [
            "Architecture" => "architecture.md",
            "Internals" => "internals.md",
            "SCPI Commands" => "scpi.md",
            "Calibration Records" => "eeprom.md",
            "Building the Components" => "building.md",
            "FPGA Development" => "fpga.md",
            "Register Map" => "registers.md",
        ],
    ],
    warnonly = [:missing_docs]
#    html_prettyurls = false, #!("local" in ARGS),
)

DocumenterVitepress.deploydocs(
    repo = "github.com/IBIResearch/RedPitayaDAQServer.git",
    target = joinpath(@__DIR__, "build"),
    branch = "gh-pages",
    devbranch = "master",
    push_preview = true,
)
