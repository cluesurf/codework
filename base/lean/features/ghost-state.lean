-- Ghost history lives in `Prop`, so Lean verifies invariants statically
-- while erasing all ghost fields completely from compiled runtime code.
structure BoundedStack where
  items : Array Int
  ghostHistory : ∃ history : List Int, history = items.toList

def pushStack (stack : BoundedStack) (x : Int) : BoundedStack :=
  let next := stack.items.push x
  { items := next, ghostHistory := ⟨next.toList, rfl⟩ }

theorem pushedTopIsElement (stack : BoundedStack) (x : Int) :
    (pushStack stack x).items.back? = some x := by
  simp [pushStack]
