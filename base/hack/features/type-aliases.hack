use namespace HH\Lib\Str;

type Point2D = (float, float);

function manhattan(Point2D $point): float {
  return $point[0] + $point[1];
}

<<__EntryPoint>>
function main(): void {
  $pair = tuple(3.0, 4.0);
  echo Str\format('%.1f', manhattan($pair)) . "\n";
}
