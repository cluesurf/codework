var elements = [10, 20, 30, 40, 50]
var middle = elements[1...4]
var total = middle.reduce(0) { |acc, x| acc + x }
System.print(total)
