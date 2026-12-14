let base = 10
let next = $base + 5
# Reassigning `$base = 20` is rejected because `let` bindings are immutable.

mut count = 0
$count += 1
$count += 1

print { base: $base, next: $next, count: $count }
