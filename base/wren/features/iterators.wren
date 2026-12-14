var total = [1, 2, 3, 4, 5]
  .where { |n| n % 2 != 0 }
  .map { |n| n * n }
  .reduce(0) { |acc, n| acc + n }

System.print(total)
