-- Record literals and projections infer field bindings from matching names.
let Endpoint = { host : Text, port : Natural }

let host = "api.local"

let port = 443

let endpoint : Endpoint = { host, port }

let extracted = endpoint.{ host, port }

let _ = assert : extracted.host === "api.local"

let _ = assert : extracted.port === 443

in  { endpoint, extracted }
