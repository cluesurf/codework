var total = 0
for (n in (2..10).where { |x| x % 2 == 0 }) {
  total = total + n
}
System.print(total)
