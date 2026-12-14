def makeAdder(step: Int32): Int32 -> Int32 =
    n -> n + step

def main(): Unit \ IO =
    let addFive = makeAdder(5);
    println(addFive(7));
    println(makeAdder(10)(3))
