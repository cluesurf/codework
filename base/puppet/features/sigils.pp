# Puppet prefixes all variable bindings with the $ sigil
$count  = 2
$scores = [10, 20]
$meta   = { 'active' => 1 }

$total = $count + $scores.length
notice("total=${total}, active=${meta['active']}")
