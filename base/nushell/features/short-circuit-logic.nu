def safe-divides [divisor: int, dividend: int]: nothing -> bool {
  ($divisor != 0) and (($dividend mod $divisor) == 0)
}

def --env probe-side-effect []: nothing -> bool {
  $env.PROBE_COUNT = ($env.PROBE_COUNT + 1)
  true
}

$env.PROBE_COUNT = 0
let divides_zero = (safe-divides 0 10)
let skipped_probe = (true or (probe-side-effect))

print {
  divides_zero: $divides_zero
  skipped_probe: $skipped_probe
  probe_count: $env.PROBE_COUNT
}
