def bump-slot [
  initial: list<int>
  select_index: closure
]: nothing -> record<counts: list<int>, call_counter: int> {
  mut counts = $initial
  mut call_counter = 0

  let index = (do $select_index)
  $call_counter += 1

  match $index {
    0 => { $counts.0 += 5 }
    1 => { $counts.1 += 5 }
    _ => { error make { msg: $"index out of range: ($index)" } }
  }

  { counts: $counts, call_counter: $call_counter }
}

print (bump-slot [10, 20] { 1 })
