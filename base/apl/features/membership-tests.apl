⍝ Membership primitive (∊) tests whether an item appears in a collection.
IsAllowedRole ← {
  allowed ← 'admin' 'editor' 'viewer'
  (⊂⍵) ∊ allowed
}

r1 ← IsAllowedRole 'editor'   ⍝ 1
r2 ← IsAllowedRole 'guest'    ⍝ 0
