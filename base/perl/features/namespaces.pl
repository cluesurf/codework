use v5.40;

package csv {
    sub format($fields) {
        return join(",", @$fields);
    }
}

package tsv {
    sub format($fields) {
        return join("\t", @$fields);
    }
}

say csv::format(["a", "b"]);
say tsv::format(["a", "b"]);
