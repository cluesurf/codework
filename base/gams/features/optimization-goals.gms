Integer Variable x, y;
Variable cost;
x.lo = 0; x.up = 10;
y.lo = 0; y.up = 10;

Equation eqCover, eqCost;
eqCover.. x + 2 * y =g= 10;
eqCost..  cost =e= 3 * x + 4 * y;

Model minCost / all /;
Solve minCost using mip minimizing cost;
Display x.l, y.l, cost.l;
