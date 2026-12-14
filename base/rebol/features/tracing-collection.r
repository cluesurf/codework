REBOL [Title: "Tracing Collection"]

head-node: make object! [name: "head" next: make object! [name: "middle" next: make object! [name: "tail" next: none]]]
orphan-a: make object! [peer: none]
orphan-b: make object! [peer: orphan-a]
orphan-a/peer: orphan-b
unset [orphan-a orphan-b]
recycle
print head-node/next/next/name
