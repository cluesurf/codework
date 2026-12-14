/ Built-in verbs (!, =, +, *) apply directly in infix position (right-to-left).
/ Named user functions apply with bracketed arguments.
divides:{[divisor;dividend] 0=divisor!dividend}

0=3!12          / 1 (infix modulo and equality)
0=5!12          / 0
divides[3;12]   / 1
divides[5;12]   / 0
