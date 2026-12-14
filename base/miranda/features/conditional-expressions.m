|| Guarded expressions evaluate only the matching branch directly into a binding
tier :: [char]
tier = "hot",  if temp >= 30
     = "mild", if temp >= 15
     = "cold", otherwise
  where
    temp = 22
