% Unpack record fields by name and tuple components by 1-based position.
type Point = record(int: x, int: y);

Point: point = (x: 3, y: 4);
tuple(string, int): entry = ("Ada", 42);

string: unpacked =
  let {
    int: x = point.x;
    int: y = point.y;
    string: name = entry.1;
    int: score = entry.2;
  } in "x=\(x), y=\(y), name=\(name), score=\(score)";

solve satisfy;
output [
  unpacked, "\n"
];
