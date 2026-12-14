USING: kernel math namespaces parser prettyprint sequences ;
IN: syntax-extensions

! Extend the parser with: repeat <count> times do [ body ]
SYNTAX: repeat
    scan-object
    "times" scan-token assert=
    "do" scan-token assert=
    scan-object
    [ suffix! ] dip suffix!
    \ times suffix! ;

SYMBOL: total

[ 0 total set repeat 3 times do [ total inc ] total get . ] with-scope  ! 3
[ 0 total set repeat 0 times do [ total inc ] total get . ] with-scope  ! 0
