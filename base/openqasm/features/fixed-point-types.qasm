OPENQASM 3.0;

// Native fixed-point angle[32] alongside deterministic 0.01-scaled integer money
angle[32] quarterTurn = pi / 2;
angle[32] halfTurn = quarterTurn + quarterTurn;

// Money stored in integer cents (scale 0.01, range 0.00..1000.00)
int[32] sumCents = 1250 + 375;
int[32] doubledCents = 1000 * 2;
