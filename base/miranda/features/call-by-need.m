|| Arguments are evaluated lazily on demand and shared via graph reduction
compute_score :: num -> num
compute_score x = x * 7

add_self :: num -> num
add_self lazy_value = lazy_value + lazy_value

ignore_first :: * -> ** -> **
ignore_first lazy_value fallback = fallback

|| Never evaluates the error thunk
skipped :: num
skipped = ignore_first (error "unused") 99

|| Evaluates compute_score 3 once, caches 21, and returns 42
doubled :: num
doubled = add_self (compute_score 3)
