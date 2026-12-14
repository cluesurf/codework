/**
 * Doubles an integer value.
 *
 * @param n The input integer to scale.
 * @returns Twice the input integer (`2 * n`).
 */
let double = (n: int): int => n * 2

let result = double(6)
assert(result == 12)
Console.log(result)
