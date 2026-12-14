def scopeDemo : Int × Int := Id.run do
  let total : Int := 10
  let innerTotal : Int := Id.run do
    let total : Int := 25
    pure total
  return (innerTotal, total)

#eval scopeDemo -- (25, 10)
