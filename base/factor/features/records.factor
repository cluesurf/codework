USING: accessors classes.tuple formatting kernel math prettyprint strings ;
IN: records

TUPLE: book
    { title string read-only }
    { pages integer read-only } ;

: <book> ( title pages -- book )
    book boa ;

: summarize-book ( book -- summary )
    [ title>> ] [ pages>> ] bi "%s (%d pages)" sprintf ;

"SICP" 657 <book> summarize-book .  ! "SICP (657 pages)"
