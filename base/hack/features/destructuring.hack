type Point = (int, int);

<<__EntryPoint>>
function main(): void {
  $point = tuple(3, 4);
  list($x, $y) = $point;

  $pair = tuple('Ada', 42);
  list($name, $score) = $pair;

  echo "x={$x}, y={$y}\n";
  echo "name={$name}, score={$score}\n";
}
