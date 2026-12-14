fn apply-twice {|f value|
    $f ($f $value)
}

put (apply-twice {|x| put (+ $x 3) } 4)
