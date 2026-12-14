def parity(n: Int32): String =
    let label = if (Int32.modulo(n, 2) == 0) "even" else "odd";
    label

def main(): Unit \ IO =
    println(parity(4));
    println(parity(7))
