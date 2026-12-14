USING: kernel math prettyprint ;
IN: stack-shuffling-modifiers

! Apply `sq` to both stacked operands via `bi@`, then sum
: sum-squares ( a b -- total )
    [ sq ] bi@ + ;

3 4 sum-squares .   ! 25
5 12 sum-squares .  ! 169
