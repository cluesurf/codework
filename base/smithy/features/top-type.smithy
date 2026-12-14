$version: "2.0"

namespace example.dynamic

// Built-in Document shape accepts any value (42, "ok", true)
operation DescribeAny {
    input := {
        @required
        value: Document
    }
    output := {
        @required
        tag: String
    }
}
