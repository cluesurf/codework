fn circle-area {|radius|
    put (* 3.141592653589793 $radius $radius)
}

var inf = (/ 1.0 0.0)
var nan = (/ 0.0 0.0)
put (circle-area 2.5) $inf $nan (== $nan $nan)
