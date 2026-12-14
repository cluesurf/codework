head = {name: "head", next: {name: "middle", next: {name: "tail", next: null}}}

createOrphanCycle = ->
  orphanA = {name: "a"}
  orphanB = {name: "b", peer: orphanA}
  orphanA.peer = orphanB
  null

createOrphanCycle()
global.gc?()
console.log head.next.next.name
