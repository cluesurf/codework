/ Monadic `.` parses and evaluates a K source string dynamically at runtime.
product:."6*7"       / 42
combined:."10+5*2"   / 20 (right-to-left: 10 + (5 * 2))
(product;combined)
