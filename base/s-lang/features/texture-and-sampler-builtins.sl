% Bilinear filtered 2D RGBA texture lookup over a [height, width, 4] array
define sample_albedo(tex, uv)
{
   variable dims = array_shape(tex);
   variable fx = uv[0] * (dims[1] - 1);
   variable fy = uv[1] * (dims[0] - 1);
   variable x0 = int(floor(fx)), y0 = int(floor(fy));
   variable x1 = min([x0 + 1, dims[1] - 1]), y1 = min([y0 + 1, dims[0] - 1]);
   variable tx = fx - x0, ty = fy - y0;
   variable top = (1.0 - tx) * tex[y0, x0, *] + tx * tex[y0, x1, *];
   variable bot = (1.0 - tx) * tex[y1, x0, *] + tx * tex[y1, x1, *];
   return (1.0 - ty) * top + ty * bot;
}

variable checker = _reshape([
   0.0, 0.0, 0.0, 1.0,  1.0, 1.0, 1.0, 1.0,
   1.0, 1.0, 1.0, 1.0,  0.0, 0.0, 0.0, 1.0
], [2, 2, 4]);
variable rgba = sample_albedo(checker, [0.5, 0.5]);
vmessage("rgba = (%.2f, %.2f, %.2f, %.2f)", rgba[0], rgba[1], rgba[2], rgba[3]);
