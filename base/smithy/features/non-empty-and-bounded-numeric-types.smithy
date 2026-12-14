$version: "2.0"

namespace example.scores

@range(min: 0, max: 100)
integer Percentage

operation ScaleScore {
    input := {
        @required
        percent: Percentage
    }
    output := {
        @required
        scaled: Integer
    }
}
