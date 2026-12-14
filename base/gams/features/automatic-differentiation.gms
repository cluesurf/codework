* GAMS computes exact derivatives of nonlinear equations automatically
Variable x, y;
x.fx = 3;

Equation eqCube;
eqCube.. y =e= power(x, 3) + 2 * x;

Model adDemo / all /;
Solve adDemo using nlp minimizing y;
* Marginal x.m holds exact f'(3) = 3 * 3^2 + 2 = 29
Display y.l, x.m;
