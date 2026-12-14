def make-node [
  label: string
  items: list<int>
]: nothing -> record<label: string, items: list<int>> {
  { label: $label, items: $items }
}

let left = (make-node "a" [1, 2])
let right = (make-node "a" [1, 2])
let different = (make-node "a" [1, 3])

print ($left == $right)
print ($left == $different)
