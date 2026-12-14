USING: combinators locals math prettyprint ;
IN: conditional-expressions

:: classify ( temp -- tier )
    {
        { [ temp 30 >= ] [ "hot" ] }
        { [ temp 15 >= ] [ "mild" ] }
        [ "cold" ]
    } cond :> tier
    tier ;

32 classify .  ! "hot"
20 classify .  ! "mild"
5 classify .   ! "cold"
