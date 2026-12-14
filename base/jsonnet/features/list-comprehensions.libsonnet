local evenSquares(numbers) = [
  number * number
  for number in numbers
  if number % 2 == 0
];

{
  squares: evenSquares(std.range(1, 10)),   // [4, 16, 36, 64, 100]
}
