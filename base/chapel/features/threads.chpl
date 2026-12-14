proc threadedSum(left: [] int, right: [] int): int {
  var leftSum = 0;
  var rightSum = 0;

  cobegin with (ref leftSum, ref rightSum) {
    leftSum = + reduce left;
    rightSum = + reduce right;
  }

  return leftSum + rightSum;
}

const total = threadedSum([1, 2, 3], [4, 5, 6]);
assert(total == 21);
writeln(total);
