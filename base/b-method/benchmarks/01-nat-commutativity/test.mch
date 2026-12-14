MACHINE test

SEES code

ASSERTIONS
    !(a).(a : BOUND => add(a, 0) = a);
    !(a, b).(a : BOUND & b : BOUND => add(a, b) = add(b, a))

END
