# diff differentiates symbolic expression trees analytically and simplify reduces them.
poly := x^3 + 2 * x^2 - 5 * x + 1:
d_poly := simplify(diff(poly, x)):
d_trig := simplify(diff(sin(x) * x, x)):

print(d_poly); # 3*x^2 + 4*x - 5
print(d_trig); # sin(x) + x*cos(x)
