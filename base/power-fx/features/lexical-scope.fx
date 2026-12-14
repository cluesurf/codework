// Outer named formula captured lexically by addBase
base = 10;

addBase(x: Number): Number =
    x + base;

// Local With() binding shadows base = 100 in the caller,
// while addBase still resolves its enclosing base = 10
caller(): Number =
    With(
        { base: 100 },
        addBase(5)
    );

result = caller(); // 15
