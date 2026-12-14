module NamedArguments

connect : {host : String} -> {port : Nat} -> {tls : Bool} -> String
connect =
  let scheme = if tls then "https" else "http"
  in scheme ++ "://" ++ host ++ ":" ++ show port

endpoint : String
endpoint = connect {tls = True, port = 443, host = "example.com"}
