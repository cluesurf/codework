USING: classes.tuple kernel multi-methods prettyprint ;
IN: multiple-dispatch

TUPLE: asteroid ;
TUPLE: ship ;

GENERIC: collide ( a b -- outcome )

METHOD: collide { ship asteroid } 2drop "shield hit" ;
METHOD: collide { asteroid ship } 2drop "shield hit" ;
METHOD: collide { asteroid asteroid } 2drop "bounce" ;
METHOD: collide { ship ship } 2drop "dock" ;

ship new asteroid new collide .      ! "shield hit"
asteroid new asteroid new collide .  ! "bounce"
