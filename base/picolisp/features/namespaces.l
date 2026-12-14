# Isolate identically named format functions in separate namespaces
(symbols 'csv 'pico)
(de format (Items) (glue "," Items))

(symbols 'tsv 'pico)
(de format (Items) (glue "^I" Items))

(symbols 'pico)
(prinl (csv~format '("a" "b")))
(prinl (tsv~format '("a" "b")))
(bye)
