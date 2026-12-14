build-graph = ->
  tail = name: "tail", next: null
  middle = name: "middle", next: tail
  head = name: "head", next: middle

  orphan-a = name: "orphanA"
  orphan-b = name: "orphanB", peer: orphan-a
  orphan-a.peer = orphan-b
  # Returning only head leaves the orphan cycle unreachable for tracing GC
  head

head = build-graph!
console.log head.next.next.name
