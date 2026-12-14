var probe-count = 0

fn safe-divides {|divisor dividend|
    and (!= $divisor 0) (== (% $dividend $divisor) 0)
}

fn probe-side-effect {
    set probe-count = (+ $probe-count 1)
    put $true
}

put (safe-divides 0 10) (or $true (probe-side-effect)) $probe-count
