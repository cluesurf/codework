10 as $base
| ($base + 5) as $next
| (reduce range(2) as $_ (0; . + 1)) as $counter
| { base: $base, next: $next, counter: $counter }
