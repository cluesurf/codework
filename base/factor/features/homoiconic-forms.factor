USING: kernel math prettyprint quotations sequences ;
IN: homoiconic-forms

: transform-and-eval ( -- op result )
    [ 2 3 + ]
    dup last                   ! inspect operator word `+`
    swap but-last \ * suffix   ! replace `+` with `*` via sequence ops
    >quotation call( -- n ) ;  ! evaluate [ 2 3 * ] -> 6

transform-and-eval swap . .    ! + then 6
