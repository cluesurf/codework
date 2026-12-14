Integer Variable x, y;
Variable obj;
x.lo = 1; x.up = 5;
y.lo = 1; y.up = 5;

Equation eqSum, eqOrder, eqObj;
eqSum..   x + y =e= 7;
eqOrder.. x + 1 =l= y;
eqObj..   obj =e= x;

Model pairModel / all /;
Solve pairModel using mip minimizing obj;
Display x.l, y.l;
