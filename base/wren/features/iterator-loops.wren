var words = ["ant", "bear", "cat"]
var total = 0
for (word in words) {
  total = total + word.count
}
System.print(total)
