% Modular material dispatch using typed interface structs and function references
typedef struct { albedo, shade } Material_Type;

private define matte_shade(mat, normal)
{
   return mat.albedo * max([0.0, normal[1]]) * [1.0, 1.0, 1.0];
}

private define glossy_shade(mat, normal)
{
   return mat.albedo * (max([0.0, normal[1]]) ^ 4) * [1.0, 1.0, 1.0];
}

define make_material(albedo, shade_handler)
{
   variable material = @Material_Type;
   material.albedo = albedo;
   material.shade = shade_handler;
   return material;
}

define render_pixel(material, normal) { return (@material.shade)(material, normal); }

variable up = [0.0, 1.0, 0.0];
variable matte = render_pixel(make_material(0.5, &matte_shade), up);
variable glossy = render_pixel(make_material(0.8, &glossy_shade), up);
vmessage("matte=(%.1f, %.1f, %.1f) glossy=(%.1f, %.1f, %.1f)",
         matte[0], matte[1], matte[2], glossy[0], glossy[1], glossy[2]);
