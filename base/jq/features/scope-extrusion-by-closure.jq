def makeAdder($offset; $value):
  $offset as $captured
  | def adder: . + $captured;
    $value | adder;

[makeAdder(10; 5), makeAdder(10; 25)]
