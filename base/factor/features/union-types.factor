USING: kernel math math.parser prettyprint sequences strings ;
IN: union-types

UNION: entity-id integer string ;

GENERIC: format-id ( id -- formatted )
M: integer format-id number>string "#" prepend ;
M: string format-id "@" prepend ;

: normalize-id ( id -- formatted )
    dup entity-id? [ format-id ] [ "invalid id" throw ] if ;

42 normalize-id .     ! "#42"
"ada" normalize-id .  ! "@ada"
