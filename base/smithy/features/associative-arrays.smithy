$version: "2.0"

namespace example.scores

map ScoreTable {
    key: String
    value: Integer
}

@examples([
    {
        title: "Update string-keyed score for lin"
        input: { scores: { ada: 95, lin: 88, sam: 91 }, name: "lin", value: 92 }
        output: { updated: 92 }
    }
])
operation UpdateScore {
    input := {
        @required scores: ScoreTable
        @required name: String
        @required value: Integer
    }
    output := { @required updated: Integer }
}
