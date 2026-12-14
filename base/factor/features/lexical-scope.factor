USING: kernel locals math prettyprint ;
IN: lexical-scope

:: make-add-base ( -- quot: ( x -- y ) )
    10 :> base
    [| x | x base + ] ;

:: call-with-local-base ( add-base: ( x -- y ) -- result )
    100 :> base
    5 add-base call( x -- y ) ;

make-add-base call-with-local-base .  ! 15
