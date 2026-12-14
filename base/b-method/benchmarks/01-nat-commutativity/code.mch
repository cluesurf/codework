MACHINE code

CONSTANTS
    BOUND,
    add

PROPERTIES
    BOUND = 0..6 &
    add : (BOUND * BOUND) --> NAT &
    !(b).(b : BOUND => add(0, b) = b) &
    !(a, b).(a : BOUND & b : BOUND & a > 0 => add(a, b) = add(a - 1, b) + 1)

END
