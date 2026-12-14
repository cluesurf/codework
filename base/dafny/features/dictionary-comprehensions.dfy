function OddSquares(nums: seq<int>): map<int, int>
{
  map n | n in nums && n % 2 != 0 :: n * n
}

method Main() {
  var squares := OddSquares([1, 2, 3, 4, 5]);
  assert squares == map[1 := 1, 3 := 9, 5 := 25];
  print squares, "\n";
}
