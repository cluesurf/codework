$version: "2.0"

namespace example.syntax

@enum([
    { value: "red" },
    { value: "green" },
    { value: "blue" },
])
string Color

operation JoinTwo {
    input := {
        @required
        first: String,
        @required
        second: String,
    }
    output := {
        @required
        joined: String,
    }
}
