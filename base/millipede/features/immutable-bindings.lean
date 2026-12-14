mp def portConfig : UInt16 := do
  let port : UInt16 := 8080
  let nextPort : UInt16 := port + 1
  -- Reassigning `port := 9090` is rejected statically because `port` is immutable
  return nextPort

#eval portConfig -- 8081
