# Immutable values prevent aliasing hazards and dangling references without manual memory management
$values = [10, 20, 30]
$sum = $values.reduce(0) |$acc, $v| { $acc + $v }
$updated = $values + [40]

notice("sum=${sum}, count=${updated.length}")
