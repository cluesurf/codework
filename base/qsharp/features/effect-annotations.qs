namespace Example {
    // Pure classical function: empty quantum effect set.
    function AddExact(a : Int, b : Int) : Int {
        return a + b;
    }

    // Operation with explicit quantum effect boundary and failure check.
    operation DivideSafe(a : Int, b : Int) : Int {
        if b == 0 {
            fail "division by zero";
        }
        return a / b;
    }

    @EntryPoint()
    operation Main() : (Int, Int) {
        // Calling DivideSafe inside AddExact is rejected statically.
        return (DivideSafe(10, 2), AddExact(3, 4));
    }
}
