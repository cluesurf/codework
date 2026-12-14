module [Endpoint, build_endpoint, unpack_endpoint]

Endpoint : { host : Str, port : U16 }

build_endpoint : Str, U16 -> Endpoint
build_endpoint = |host, port|
    { host, port }

unpack_endpoint : Endpoint -> (Str, U16)
unpack_endpoint = |{ host, port }|
    (host, port)

endpoint = build_endpoint("api.local", 443)
expect unpack_endpoint(endpoint) == ("api.local", 443)
