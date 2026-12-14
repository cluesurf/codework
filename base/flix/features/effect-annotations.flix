eff RaisesDivZero {
    def divByZero(): Int32
}

def divideSafe(a: Int32, b: Int32): Int32 \ RaisesDivZero =
    if (b == 0) RaisesDivZero.divByZero() else a / b

def addExact(a: Int32, b: Int32): Int32 =
    a + b

def main(): Unit \ IO =
    let quotient = run {
        divideSafe(10, 2)
    } with handler RaisesDivZero {
        def divByZero(_resume) = 0
    };
    println(quotient);
    println(addExact(3, 4))
