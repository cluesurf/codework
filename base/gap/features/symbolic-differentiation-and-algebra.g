x := Indeterminate(Rationals, "x");
poly := x^3 + 2 * x^2 - 5 * x + 1;
deriv := Derivative(poly);
Print(deriv, "\n");
