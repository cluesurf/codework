grammar SumGrammar {
    rule TOP { $<left>=\d+ '+' $<right>=\d+ }
}

class SumActions {
    method TOP($/) {
        make $<left>.Int + $<right>.Int;
    }
}

say SumGrammar.parse('14 + 28', actions => SumActions.new).made;
say SumGrammar.parse('3 + 4',   actions => SumActions.new).made;
