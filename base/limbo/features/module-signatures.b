implement Counter;

Counter: module {
    T: adt {
        n: int;
    };
    zero:  fn(): T;
    inc:   fn(c: T): T;
    value: fn(c: T): int;
};

zero(): Counter->T { return Counter->T(0); }
inc(c: Counter->T): Counter->T { return Counter->T(c.n + 1); }
value(c: Counter->T): int { return c.n; }
reset(c: Counter->T): Counter->T { return Counter->T(0); } # hidden from callers
