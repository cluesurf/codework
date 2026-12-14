type node = {value: int}

let isSameIdentity = (left: node, right: node): bool => left === right

let first = {value: 1}
let second = {value: 1}
let same = first

assert(first == second)
assert(isSameIdentity(first, same) == true)
assert(isSameIdentity(first, second) == false)
Console.log((first == second, isSameIdentity(first, same), isSameIdentity(first, second)))
