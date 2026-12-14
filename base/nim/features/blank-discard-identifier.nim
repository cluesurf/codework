proc secondValue[A, B](pair: (A, B)): B =
  let (_, second) = pair
  second

echo secondValue((10, 42))
echo secondValue(("skip", "keep"))
