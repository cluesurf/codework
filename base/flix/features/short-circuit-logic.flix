def safeDivides(divisor: Int32, dividend: Int32): Bool =
    divisor != 0 and Int32.modulo(dividend, divisor) == 0

def probeSideEffect(counter: Ref[Int32, r]): Bool \ r =
    Ref.put(Ref.get(counter) + 1, counter);
    true

def main(): Unit \ IO =
    println(safeDivides(0, 10));
    region rc {
        let probeCount = Ref.fresh(rc, 0);
        let outcome = true or probeSideEffect(probeCount);
        println((outcome, Ref.get(probeCount)))
    }
