def multiply(a: Int32): Int32 -> Int32 =
    b -> a * b

def main(): Unit \ IO =
    let double = multiply(2);
    println(double(9))
