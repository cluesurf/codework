typeside BoolTy = literal {
  types Bool
  constants true false : Bool
  functions
    not : Bool -> Bool
    and or : Bool, Bool -> Bool
  equations
    not(true) = false not(false) = true
    and(true, true) = true and(true, false) = false
    or(false, false) = false or(true, false) = true
}
