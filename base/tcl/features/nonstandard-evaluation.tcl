proc label_expr {exprSource} {
    set value [uplevel 1 [list expr $exprSource]]
    return "$exprSource = $value"
}

puts [label_expr {2 + 3}]
