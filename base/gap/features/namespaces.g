csv := rec(
    Format := x -> Concatenation(String(x), ",")
);

tsv := rec(
    Format := x -> Concatenation(String(x), "\t")
);

Print(csv.Format(42), "\n");
Print(tsv.Format(42), "\n");
