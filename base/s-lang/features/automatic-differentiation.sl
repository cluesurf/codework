% Exact forward-mode automatic differentiation via S-Lang dual-number structs
typedef struct { val, der } Dual_Type;

define dual(v, d)
{
   variable z = @Dual_Type;
   z.val = double(v);
   z.der = double(d);
   return z;
}

define dual_add(a, b) { return dual(a.val + b.val, a.der + b.der); }
define dual_mul(a, b) { return dual(a.val * b.val, a.der * b.val + a.val * b.der); }

define grad_poly(x)
{
   variable xd = dual(x, 1.0);
   variable x3 = dual_mul(dual_mul(xd, xd), xd);
   variable two_x = dual_mul(dual(2.0, 0.0), xd);
   return dual_add(x3, two_x).der;
}

vmessage("f'(3.0) = %.1f", grad_poly(3.0));
