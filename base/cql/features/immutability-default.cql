typeside Ty = literal {
  imports sql
  constants base next : Integer
  equations
    base = 10
    next = plus(base, 5)
}

schema Counter = literal : Ty {
  entities State
  attributes value : State -> Integer
}

instance AfterTwo = literal : Counter {
  generators c : State
  equations c.value = 2
}
