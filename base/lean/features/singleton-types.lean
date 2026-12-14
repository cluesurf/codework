def readyTag : String := "ready"

abbrev ReadyTag := { value : String // value = readyTag }

def acceptOnlyReady (tag : ReadyTag) : Bool :=
  tag.val == readyTag

def accepted : Bool :=
  acceptOnlyReady ⟨readyTag, rfl⟩
-- Passing `"pending"` fails at compile time because no proof of `"pending" = readyTag` exists.
