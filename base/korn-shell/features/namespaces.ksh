#!/usr/bin/env ksh
namespace csv {
    function format {
        print -r -- "\"$1\""
    }
}

namespace tsv {
    function format {
        printf '%s\t\n' "$1"
    }
}

.csv.format "ada"
.tsv.format "ada"
