# All Puppet variables are immutable once bound in a scope
$base = 10
$next = $base + 5

# Accumulating updates uses functional reduction rather than mutation
$counter = [1, 1].reduce(0) |$acc, $step| { $acc + $step }
notice("base=${base}, next=${next}, counter=${counter}")
