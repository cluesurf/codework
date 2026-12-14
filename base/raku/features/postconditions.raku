sub abs-val(Int $x --> Int) {
    POST { $_ >= 0 && ($_ == $x || $_ == -$x) }
    $x < 0 ?? -$x !! $x
}

say abs-val(-7);
say abs-val(4);
