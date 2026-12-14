let multiply = (a: int): (int => int) => b => a * b

let double = multiply(2)

assert(double(9) == 18)
assert(multiply(2)(9) == 18)
Console.log(double(9))
