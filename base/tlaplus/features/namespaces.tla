---- MODULE Namespaces ----
Csv == INSTANCE CsvFormat
Tsv == INSTANCE TsvFormat

Main(x) ==
    [csv |-> Csv!Format(x), tsv |-> Tsv!Format(x)]
====
