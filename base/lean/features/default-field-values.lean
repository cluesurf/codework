structure ServerOptions where
  host : String := "localhost"
  port : Nat := 8080
  tls : Bool := false
  deriving Repr

def customServer : ServerOptions :=
  { port := 9000 }

def summary : String :=
  s!"{customServer.host}:{customServer.port} (tls={customServer.tls})"
