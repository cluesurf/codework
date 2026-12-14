$version: "2.0"

namespace example.users

operation FindNick {
    input := { @required id: Integer }
    output := {
        // Optional member: null/absent when id has no nickname
        nick: String
    }
}

operation NickLength {
    input := { @required id: Integer }
    output := {
        @required
        length: Integer = 0
    }
}
