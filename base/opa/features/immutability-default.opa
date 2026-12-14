base = 10;
next = base + 5;

// Plain bindings are immutable by default; Mutable.make opts into updates.
counter = Mutable.make(0);
counter.set(counter.get() + 1);
counter.set(counter.get() + 1);
count = counter.get();

println("base={base}, next={next}, count={count}");
