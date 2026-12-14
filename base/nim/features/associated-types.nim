type
  Container = concept c, type C
    c.get() is C.Item

  IntBox = object
    value: int

template Item(T: typedesc[IntBox]): typedesc = int

proc get(box: IntBox): int =
  box.value

proc readItem(c: Container): auto =
  c.get()

echo readItem(IntBox(value: 42))
