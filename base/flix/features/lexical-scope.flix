def addBase(x: Int32): Int32 =
    let base = 10;
    def inner(v: Int32): Int32 = v + base;
    inner(x)

def caller(): Int32 =
    let base = 100;
    let _ = base;
    addBase(5)

def main(): Unit \ IO =
    println(caller())
