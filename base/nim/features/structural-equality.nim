type
  Node = object
    label: string
    children: seq[int]

let left = Node(label: "a", children: @[1, 2])
let same = Node(label: "a", children: @[1, 2])
let different = Node(label: "a", children: @[1, 3])

echo left == same
echo left == different
