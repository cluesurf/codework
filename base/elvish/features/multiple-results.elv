fn divmod {|dividend divisor|
    var rem = (% $dividend $divisor)
    var quot = (/ (- $dividend $rem) $divisor)
    put $quot $rem
}

var q r = (divmod 17 5)
put $q $r
