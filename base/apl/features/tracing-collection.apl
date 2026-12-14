⍝ Workspace memory management traces live roots and reclaims unreachable cycles.
BuildGraph ← {
  head ← ⎕NS '' ⋄ middle ← ⎕NS '' ⋄ tail ← ⎕NS ''
  tail.value ← 'tail'
  head.next ← middle ⋄ middle.next ← tail

  orphanA ← ⎕NS '' ⋄ orphanB ← ⎕NS ''
  orphanA.peer ← orphanB ⋄ orphanB.peer ← orphanA
  head
}

head ← BuildGraph 0
freeWorkspace ← ⎕WA   ⍝ triggers workspace compaction, freeing orphanA <-> orphanB
surviving ← head.next.next.value   ⍝ 'tail'
