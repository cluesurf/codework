import "stats" for min, max

System.print(min.call(3, 7))
System.print(max.call(3, 7))
// Referencing abs(-3) is an unbound-name error because abs was not imported
