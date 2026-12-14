% Algebraic sum types combine tagged enum constructors with `++`.
enum Radius = { R2 };
enum Box = { B3x4 };
enum Shape = Circle(Radius) ++ Rectangle(Box);

array[Radius] of float: radii = array1d(Radius, [2.0]);
array[Box] of tuple(float, float): dimensions = array1d(Box, [(3.0, 4.0)]);

function float: area(Shape: shape) =
  if shape in Circle(Radius) then
    let { float: r = radii[Circle^-1(shape)]; } in 3.141592653589793 * r * r
  else
    let { tuple(float, float): d = dimensions[Rectangle^-1(shape)]; } in d.1 * d.2
  endif;

solve satisfy;
output [
  "area(Circle(2.0)) = ", show(area(Circle(R2))), "\n",
  "area(Rectangle(3.0, 4.0)) = ", show(area(Rectangle(B3x4))), "\n"
];
