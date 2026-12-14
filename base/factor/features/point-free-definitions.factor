USING: kernel math prettyprint sequences ;
IN: point-free-definitions

: square ( n -- n^2 ) dup * ;

! Point-free pipeline with no named list parameter
: sum-of-squares ( seq -- total )
    [ square ] map sum ;

{ 1 2 3 4 } sum-of-squares .  ! 30
{ 3 4 } sum-of-squares .      ! 25
