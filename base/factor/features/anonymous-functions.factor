USING: kernel math prettyprint ;
IN: anonymous-functions

! Return an anonymous curried quotation capturing step
: make-adder ( step -- quot: ( n -- sum ) )
    [ + ] curry ;

7 5 make-adder call( n -- sum ) .   ! 12
3 10 make-adder call( n -- sum ) .  ! 13
