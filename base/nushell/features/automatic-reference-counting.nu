# Nushell's Rust runtime manages shared immutable values with atomic
# reference counting (Arc) and drops them deterministically with zero GC.
def release-handle [
  state: record<label: string, references: int, log: list<string>>
]: nothing -> record<label: string, references: int, log: list<string>> {
  let remaining = $state.references - 1
  let updated_log = if $remaining == 0 {
    $state.log | append $"deinit:($state.label)"
  } else {
    $state.log
  }
  { label: $state.label, references: $remaining, log: $updated_log }
}

mut buffer = { label: "alpha", references: 2, log: [] }
# Clearing the first binding keeps the buffer alive while the second holds it
$buffer = (release-handle $buffer)
print $buffer.log

# Clearing the second binding drops the final reference and records deinit
$buffer = (release-handle $buffer)
print $buffer.log
