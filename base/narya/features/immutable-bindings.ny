def port : Nat := 8080
def nextPort : Nat := add port 1
-- Reassigning port := 9090 is rejected; all bindings are immutable
