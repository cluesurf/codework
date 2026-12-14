// Every Power Fx construct is an expression that yields a value directly
parity(n: Number): Text =
    With(
        { label: If(Mod(n, 2) = 0, "even", "odd") },
        label
    );

evenResult = parity(4); // "even"
oddResult = parity(7);  // "odd"
