def area : Int := Id.run do
  let width := 6
  let height := 7
  pure (width * height)

#eval area -- 42
