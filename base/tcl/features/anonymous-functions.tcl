proc makeAdder {step} {
    return [list apply {{s x} {expr {$x + $s}}} $step]
}

set addFive [makeAdder 5]
puts [{*}$addFive 7]
