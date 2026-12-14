// Declarative cell formulas form a dependency graph recalculated automatically
SheetSnapshot := Type( { B1: Number, C1: Number } );

B1 = A1 * 2;
C1 = B1 + 10;

// Initial state A1 = 4 -> { B1: 8, C1: 18 }
seedSheet(): SheetSnapshot = {
    Set(A1, 4);
    { B1: B1, C1: C1 }
};

// Updating A1 = 7 propagates topologically -> { B1: 14, C1: 24 }
editCell(): SheetSnapshot = {
    Set(A1, 7);
    { B1: B1, C1: C1 }
};
