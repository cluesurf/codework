Red []

tail-node: object [label: "tail" next: none]
middle-node: object [label: "middle" next: tail-node]
head-node: object [label: "head" next: middle-node]

orphan-a: object [label: "a" peer: none]
orphan-b: object [label: "b" peer: orphan-a]
orphan-a/peer: orphan-b

orphan-a: none
orphan-b: none
recycle

print head-node/next/next/label  ; tail
