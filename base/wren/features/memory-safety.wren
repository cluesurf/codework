// Wren enforces memory safety via bounds-checked collections and managed references.
var numbers = [10, 20, 30, 40]
var sliceSum = numbers[1..2].reduce(0) { |acc, n| acc + n }
numbers.add(50)
System.print("sliceSum=%(sliceSum) count=%(numbers.count)")
