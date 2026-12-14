// FAUST `environment { ... }` blocks group declarations into isolated namespaces.
csv = environment {
    separator = 44; // ASCII ','
    format(a, b) = (a, separator, b);
};

tsv = environment {
    separator = 9; // ASCII '\t'
    format(a, b) = (a, separator, b);
};

// Both `format` functions coexist cleanly under their qualified namespace paths:
// csv.format(97, 98) -> (97, 44, 98), tsv.format(97, 98) -> (97, 9, 98)
process = csv.format(97, 98), tsv.format(97, 98);
