typeside Ty = literal { imports sql }

schema CounterSig = literal : Ty {
  entities Counter
  foreign_keys inc : Counter -> Counter
  attributes value : Counter -> Integer
}

schema CounterImpl = literal : Ty {
  entities Counter
  foreign_keys inc reset : Counter -> Counter
  attributes value : Counter -> Integer
}

mapping Counter = literal : CounterSig -> CounterImpl {
  entities Counter -> Counter
  foreign_keys inc -> inc
  attributes value -> value
}
