local oddSquares(numbers) = {
  [std.toString(number)]: number * number
  for number in numbers
  if number % 2 != 0
};

{
  squares: oddSquares([1, 2, 3, 4, 5]),   // { "1": 1, "3": 9, "5": 25 }
}
