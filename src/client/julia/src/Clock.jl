export ClockStatus, clockStatus, clockCounters, resetClock!, clearClockStatus!
export BoardRole, PRIMARY, SECONDARY, STANDALONE, boardRole, boardRole!

"""
    BoardRole

Clock source of a board, see [`boardRole!`](@ref).

- `PRIMARY`: own ADC clock. The first board of a cluster and every single unmodified board.
- `SECONDARY`: clock and trigger from the previous board over the SATA cable.
- `STANDALONE`: a board modified as a secondary that runs alone, on a clock of its processor.
  This clock has more jitter than the others.
"""
@enum BoardRole PRIMARY SECONDARY STANDALONE

"""
    boardRole(rp::RedPitaya)

Return the [`BoardRole`](@ref) of `rp`.
"""
function boardRole(rp::RedPitaya)
  name = query(rp, "RP:CLOCK:ROLE?", String)
  for role in instances(BoardRole)
    string(role) == name && return role
  end
  error("RP $(rp.host): unknown board role $name")
end

"""
    boardRole!(rp::RedPitaya, role::BoardRole)

Set the role of `rp`. Only in configuration mode. A change switches the PL clock and resets the
board to its default configuration. [`RedPitayaCluster`](@ref) sets the roles of its boards.

Throws if the board has no clock in the new role: a `SECONDARY` without SATA clock, or a board
modified as a secondary as `PRIMARY`. The board keeps the role and starts as soon as the clock
is there. A high level on `DIO0_N` forces `SECONDARY`; other roles throw then. Without a role
set by software, a board is `PRIMARY` if `DIO0_N` is low. The role does not survive a reboot.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function boardRole!(rp::RedPitaya, role::BoardRole)
  command = string("RP:CLOCK:ROLE ", role)
  code = query(rp, command, Int)
  if code == -12
    hint = role == SECONDARY ? "no SATA clock: is the cable plugged in and the previous board running?" :
           role == PRIMARY ? "is this board modified as a secondary? Then use STANDALONE" :
           "the clock of the processor could not be used"
    error("RP $(rp.host): no PL clock as $role ($hint)")
  elseif code < 0
    throw(CommandRefusedError(rp, command, code))
  end
  updateLocalCopies!(rp)
  return true
end

# Role of board `i` of `n` in a cluster. A single board keeps its role. Boards that run but
# lost their configuration when the previous board restarted get the defaults again.
function prepareClusterClock!(rp::RedPitaya, i::Integer, n::Integer)
  n == 1 && return nothing
  role = i == 1 ? PRIMARY : SECONDARY
  status = serverStatus(rp)
  if boardRole(rp) != role || status.plClockMissing || status.plConfigLost
    enterConfiguration!(rp)
    boardRole!(rp, role)
    clearClockStatus!(rp)
  end
  return nothing
end

"""
    ClockStatus

Status of the PL clock as reported by the clock guard of the FPGA image.

- `locked`, `sataLocked`: lock of the main and of the SATA clock MMCM. `sataLocked` shows whether
  a SATA clock is there, also on a board that does not use it
- `running`: the PL clock is running
- `linkOK`: register accesses reach the PL
- `primary`: the board runs on its own ADC clock, see [`boardRole`](@ref)
- `configLost`: the PL registers were reset after a loss of the PL clock since the last [`clearClockStatus!`](@ref)
- `relocks`: number of automatic MMCM resets
- `raw`: the status word
"""
struct ClockStatus
  locked::Bool
  sataLocked::Bool
  running::Bool
  linkOK::Bool
  primary::Bool
  configLost::Bool
  relocks::Int
  raw::UInt32
end

function ClockStatus(raw::UInt32)
  bit(n) = (raw >> n) & 1 == 1
  return ClockStatus(bit(0), bit(1), bit(2), bit(3), bit(4), bit(13), Int((raw >> 16) & 0xFF), raw)
end

"""
    clockStatus(rp::RedPitaya)

Return the [`ClockStatus`](@ref) of `rp`.
"""
clockStatus(rp::RedPitaya) = ClockStatus(query(rp, "RP:CLOCK:STATus?", UInt32))

"""
    clockCounters(rp::RedPitaya)

Return the number of register accesses that timed out and the number that were answered by the
clock guard because the PL clock was missing, as `(timeouts, blocked)`.
"""
function clockCounters(rp::RedPitaya)
  raw = query(rp, "RP:CLOCK:COUNTers?", UInt32)
  return (timeouts = Int(raw >> 16), blocked = Int(raw & 0xFFFF))
end

"""
    resetClock!(rp::RedPitaya)

Reset the MMCMs of `rp` and apply the default configuration of the PL afterwards. Only in
configuration mode. Throws if the PL clock does not come back.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function resetClock!(rp::RedPitaya)
  result = query(rp, "RP:CLOCK:RESet", Bool)
  updateLocalCopies!(rp)
  return result
end

"""
    clearClockStatus!(rp::RedPitaya)

Clear the sticky clock status of `rp`. If the PL configuration was lost, the default
configuration is applied first. Only in configuration mode and with PL clock.

Return `true`; throw a [`CommandRefusedError`](@ref) if the server refuses the command.
"""
function clearClockStatus!(rp::RedPitaya)
  result = query(rp, "RP:CLOCK:CLEar", Bool)
  updateLocalCopies!(rp)
  return result
end

# Throws if the PL clock of `rp` is missing or its configuration was lost.
function checkPLClock(rp::RedPitaya)
  status = serverStatus(rp)
  if status.plClockMissing
    error("RP $(rp.host): the PL clock is missing (secondary without SATA clock?)")
  elseif status.plConfigLost
    error("RP $(rp.host): the PL configuration was lost after a loss of the PL clock; configure the board again and call clearClockStatus!")
  end
  return nothing
end
