% Symbolic Math Toolbox differentiates and simplifies exact algebraic ASTs
syms x
poly = x^3 + 2 * x^2 - 5 * x + 1;
polyDeriv = simplify(diff(poly, x));

productExpr = sin(x) * x;
productDeriv = simplify(diff(productExpr, x));

assert(isequal(polyDeriv, 3 * x^2 + 4 * x - 5));
assert(isequal(productDeriv, sin(x) + x * cos(x)));
