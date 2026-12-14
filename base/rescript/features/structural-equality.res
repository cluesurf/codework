type node = Node(string, array<int>)

let first = Node("a", [1, 2])
let second = Node("a", [1, 2])
let third = Node("a", [1, 3])

let equalByValue = first == second
let differsByElement = first == third

assert(equalByValue == true)
assert(differsByElement == false)
Console.log((equalByValue, differsByElement))
