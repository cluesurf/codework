proc applyTwice {fn value} {
    return [{*}$fn [{*}$fn $value]]
}

set addThree [list apply {{x} {expr {$x + 3}}}]
puts [applyTwice $addThree 4]
