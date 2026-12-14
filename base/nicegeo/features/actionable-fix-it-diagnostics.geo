def fixItDemo : Int :=
  let totalCount : Int := 41
  -- Referencing `totalCout` emits file:line:col and suggests `totalCount`
  -- Reassigning immutable `count := 2` suggests binding with `mut`
  totalCount + 1
