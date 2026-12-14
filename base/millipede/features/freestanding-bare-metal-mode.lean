-- Freestanding Millipede function: no libc, no OS runtime, no heap allocator
mp def addMmio (a : UInt32) (b : UInt32) : UInt32 :=
  a +% b

theorem addMmio_comm (a b : UInt32) : addMmio a b = addMmio b a := by
  simp [addMmio, UInt32.add_comm]
