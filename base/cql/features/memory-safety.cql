typeside Ty = literal {
  imports sql
}

schema Seq = literal : Ty {
  entities Item
  attributes val : Item -> Integer
}

instance Owned = literal : Seq {
  generators a b : Item
  equations a.val = 10 b.val = 20
}

query ReadOnlySlice = literal : Seq -> Seq {
  entity Item -> { from i:Item attributes val -> i.val }
}

instance Borrowed = eval ReadOnlySlice Owned
