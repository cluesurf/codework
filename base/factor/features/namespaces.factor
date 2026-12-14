USING: sequences ;
IN: demo.csv

: format ( fields -- text ) "," join ;

USING: sequences ;
IN: demo.tsv

: format ( fields -- text ) "\t" join ;

USING: prettyprint ;
QUALIFIED-WITH: demo.csv csv
QUALIFIED-WITH: demo.tsv tsv
IN: namespaces-demo

: main ( -- )
    { "a" "b" } csv:format .  ! "a,b"
    { "a" "b" } tsv:format . ; ! "a\tb"

MAIN: main
