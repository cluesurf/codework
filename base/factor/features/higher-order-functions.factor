USING: kernel math prettyprint ;
IN: higher-order-functions

: apply-twice ( x quot: ( a -- a ) -- y )
    dup [ call ] dip call ; inline

4 [ 3 + ] apply-twice .  ! 10
3 [ 2 * ] apply-twice .  ! 12
