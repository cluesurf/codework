% Forward-mode JVP and reverse-mode VJP for f(x, y) = x*y + x*x
define jvp_f(x, y, tx, ty)
{
   variable val = x * y + x * x;
   variable d_val = (tx * y + x * ty) + (2.0 * x * tx);
   return (val, d_val);
}

define vjp_f(x, y, cot)
{
   variable val = x * y + x * x;
   variable gx = (y + 2.0 * x) * cot;
   variable gy = x * cot;
   return (val, [gx, gy]);
}

variable v_fwd, d_val, v_rev, grad;
(v_fwd, d_val) = jvp_f(3.0, 2.0, 1.0, 0.0);
(v_rev, grad) = vjp_f(3.0, 2.0, 1.0);
vmessage("jvp: val=%.1f d_val=%.1f", v_fwd, d_val);
vmessage("vjp: val=%.1f grad=(%.1f, %.1f)", v_rev, grad[0], grad[1]);
