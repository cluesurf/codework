/ K organizes modules under dotted root namespaces switched via \d.
\d .csv
format:{[items] ","/items}

\d .tsv
format:{[items] "\t"/items}

\d .
.csv.format ("a";"b")   / "a,b"
.tsv.format ("a";"b")   / "a\tb"
