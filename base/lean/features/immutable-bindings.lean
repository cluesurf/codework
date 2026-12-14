def nextPortDemo : Nat :=
  let port := 8080
  let nextPort := port + 1
  -- Reassigning `port := 9090` is rejected at compile time because `port` is immutable.
  nextPort

def result : Nat :=
  nextPortDemo
