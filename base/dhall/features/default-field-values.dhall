-- Record completion (::) fills omitted fields from a schema's default record.
let ServerOptions =
      { Type = { host : Text, port : Natural, tls : Bool }
      , default = { host = "localhost", port = 8080, tls = False }
      }

let server = ServerOptions::{ port = 9000 }

let _ = assert : server === { host = "localhost", port = 9000, tls = False }

in  { ServerOptions, server }
