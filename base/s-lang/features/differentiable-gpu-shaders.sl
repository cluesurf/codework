% Differentiable kernel loss(x, y) = x^2 + 3y paired with its reverse-mode adjoint
define loss(x, y)
{
   return x * x + 3.0 * y;
}

define bwd_diff_loss(x, y, d_out)
{
   variable dx = 2.0 * x * d_out;
   variable dy = 3.0 * d_out;
   return (dx, dy);
}

variable dx1, dy1, dx2, dy2;
(dx1, dy1) = bwd_diff_loss(4.0, 2.0, 1.0);
(dx2, dy2) = bwd_diff_loss(-1.5, 5.0, 2.0);
vmessage("(4.0, 2.0, 1.0)  -> (%.1f, %.1f)", dx1, dy1);
vmessage("(-1.5, 5.0, 2.0) -> (%.1f, %.1f)", dx2, dy2);
