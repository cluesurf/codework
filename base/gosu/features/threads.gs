uses java.lang.Thread

function threadedSum(left : List<Integer>, right : List<Integer>) : int {
  var slots = new int[2]
  var first = new Thread(\ -> {
    var total = 0
    for (n in left) { total += n }
    slots[0] = total
  })
  var second = new Thread(\ -> {
    var total = 0
    for (n in right) { total += n }
    slots[1] = total
  })
  first.start()
  second.start()
  first.join()
  second.join()
  return slots[0] + slots[1]
}

print(threadedSum({1, 2, 3}, {4, 5, 6}))
