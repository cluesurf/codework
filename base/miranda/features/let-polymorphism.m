|| Local polymorphic bindings generalize across distinct instantiations
result :: (num, [char])
result = (ident 42, ident "ok")
  where
    ident x = x
