def connect (host : String) (port : Nat) (tls : Bool) : String :=
  let scheme := if tls then "https" else "http"
  s!"{scheme}://{host}:{port}"

def endpoint : String :=
  connect (tls := true) (port := 443) (host := "example.com")
