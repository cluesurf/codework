USING: math.ranges prettyprint sequences ;
IN: ranges

: sum-even-range ( start stop step -- total )
    <range> sum ;

2 10 2 sum-even-range .  ! 30
