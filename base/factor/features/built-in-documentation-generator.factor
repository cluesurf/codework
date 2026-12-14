USING: help.markup help.syntax math prettyprint ;
IN: built-in-documentation-generator

: add-tax ( price rate -- total )
    1 + * ;

HELP: add-tax
{ $values { "price" number } { "rate" number } { "total" number } }
{ $description "Computes the total price after applying a fractional tax rate." }
{ $examples
    { $example "USING: built-in-documentation-generator prettyprint ;"
        "100.0 0.08 add-tax ."
        "108.0" }
} ;

! Generate HTML reference docs with:
! factor -e='USING: help.html ; generate-help'
100.0 0.08 add-tax .  ! 108.0
