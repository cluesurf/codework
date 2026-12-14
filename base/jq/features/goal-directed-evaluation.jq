def findFirstEven:
  first([3, 5, 8, 9][] | select(. % 2 == 0));

findFirstEven
