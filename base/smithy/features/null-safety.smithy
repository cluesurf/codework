$version: "2.0"

namespace example.places

operation FindCity {
    input := {
        @required
        code: String
    }
    output := {
        // Optional member: absent when code is not found
        city: String
    }
}

structure ResolvedCity {
    city: String = "unknown"
}
