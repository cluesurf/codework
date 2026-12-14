// Special $-prefixed variables in OpenSCAD use dynamic scope
$scale = 2;

function scaled(value) = value * $scale;

function with_scale_ten(value) =
  let ($scale = 10)
  scaled(value);

echo(scaled(4));         // ECHO: 8
echo(with_scale_ten(4)); // ECHO: 40
