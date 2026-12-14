% Vectorized ray-triangle shadow query using S-Lang 3-vector array math
private define cross3(a, b)
{
   return [a[1]*b[2] - a[2]*b[1], a[2]*b[0] - a[0]*b[2], a[0]*b[1] - a[1]*b[0]];
}

define trace_shadow_ray(tri, origin, dir)
{
   variable e1 = tri[1, *] - tri[0, *];
   variable e2 = tri[2, *] - tri[0, *];
   variable h = cross3(dir, e2);
   variable det = sum(e1 * h);
   if (abs(det) < 1e-7) return 0.0;
   variable inv = 1.0 / det;
   variable s = origin - tri[0, *];
   variable u = inv * sum(s * h);
   if ((u < 0.0) || (u > 1.0)) return 0.0;
   variable q = cross3(s, e1);
   variable v = inv * sum(dir * q);
   if ((v < 0.0) || (u + v > 1.0)) return 0.0;
   return (inv * sum(e2 * q) > 0.0) ? 1.0 : 0.0;
}

variable tri = _reshape([-1.0, -1.0, -2.0,  1.0, -1.0, -2.0,  0.0, 1.0, -2.0], [3, 3]);
vmessage("hit=%.1f miss=%.1f",
         trace_shadow_ray(tri, [0.0, 0.0, 0.0], [0.0, 0.0, -1.0]),
         trace_shadow_ray(tri, [0.0, 0.0, 0.0], [0.0, 1.0, 0.0]));
