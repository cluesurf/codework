$version: "2.0"

namespace example.collections

map PortMap {
    key: String
    value: Integer
}

metadata ports = {
    http: 80
    https: 443
    ssh: 22
}

structure PortLookup {
    @required
    httpsPort: Integer = 443
}
