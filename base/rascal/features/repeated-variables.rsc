module RepeatedVars

// Non-linear pattern unifies both occurrences of x automatically
bool samePair(<&T x, x>) = true;
default bool samePair(tuple[&T, &T] _) = false;

tuple[bool, bool] demoSame() = <samePair(<5, 5>), samePair(<5, 6>)>;
