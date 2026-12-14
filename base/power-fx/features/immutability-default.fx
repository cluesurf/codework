// Named formulas are immutable by default and reject reassignment
base = 10;
next = base + 5; // 15

// Explicit mutable state is confined to behavioral formulas via Set()
incrementCounter(): Number = {
    Set(count, 0);
    Set(count, count + 1);
    Set(count, count + 1);
    count // 2
};
