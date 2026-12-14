$version: "2.0"

namespace example.users

@examples([
    {
        title: "Explicit null nickname falls back to guest"
        input: { nickname: null }
        output: { displayName: "guest" }
    }
])
operation DisplayName {
    input := {
        nickname: String
    }
    output := {
        @required
        displayName: String = "guest"
    }
}
