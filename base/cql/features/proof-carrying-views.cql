typeside Ty = literal { imports sql }

schema MemView = literal : Ty {
  entities Slot
  attributes addr : Slot -> Integer value : Slot -> Integer
}

instance Before = literal : MemView {
  generators s1 s2 : Slot
  equations s1.addr = 1 s1.value = 10 s2.addr = 2 s2.value = 20
}

instance After = literal : MemView {
  generators s1 s2 : Slot
  equations s1.addr = 1 s1.value = 20 s2.addr = 2 s2.value = 10
}
