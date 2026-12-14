⍝ Dyalog APL invokes .NET classes directly on the shared CLR heap via ⎕USING.
⎕USING ← 'System.Collections'

list ← ⎕NEW ArrayList
_ ← list.Add ⊂'alpha'
_ ← list.Add ⊂'beta'
size ← list.Count   ⍝ 2
