* GAMS statically distinguishes sets, scalars, parameters, variables, and equations
Scalar unitPrice / 15 /;
Scalar quantity  / 3 /;
Scalar lineTotal;
lineTotal = unitPrice * quantity;
Display lineTotal;
