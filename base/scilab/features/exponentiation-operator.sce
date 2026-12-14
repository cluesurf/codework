nested = 2 ** (3 ** 2); // 512
chained = 2 ** 3 ** 2;  // 64 (left-associative in Scilab)
negated = -2 ** 2;      // -4 (power binds tighter than unary minus)
disp([nested, chained, negated]);
