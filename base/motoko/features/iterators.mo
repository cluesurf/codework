import Iter "mo:base/Iter";

func oddSquareSum(numbers : [Int]) : Int {
  let odds = Iter.filter<Int>(numbers.vals(), func(n) { n % 2 != 0 });
  let squares = Iter.map<Int, Int>(odds, func(n) { n * n });
  var total : Int = 0;
  for (square in squares) {
    total += square;
  };
  total
};

assert (oddSquareSum([1, 2, 3, 4, 5]) == 35);
