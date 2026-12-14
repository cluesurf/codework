USING: arrays kernel prettyprint sequences ;
IN: array-literals

: inspect-primes ( -- summary )
    { 2 3 5 7 11 }
    [ length ] [ first ] [ last ] tri 3array ;

inspect-primes .  ! { 5 2 11 }
