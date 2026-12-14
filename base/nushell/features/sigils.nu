# Nushell marks every variable reference with the `$` sigil across
# scalars, lists, records, and built-ins such as `$in` and `$env`.
def summarize-sigils []: nothing -> int {
  let count: int = 2
  let scores: list<int> = [10, 20]
  let meta: record<active: int> = { active: 1 }

  if $meta.active == 1 {
    $count + ($scores | length)
  } else {
    $count
  }
}

print (summarize-sigils)
