def area : Nat := Id.run do
  let width := 6
  let height := 7
  return width * height

-- `width` and `height` are not in scope outside the block above.
theorem areaValue : area = 42 :=
  rfl
