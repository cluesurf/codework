def clamp(value: Int32, low: Int32, high: Int32): Int32 = {
    if (value < low) {
        low
    } else if (value > high) {
        high
    } else {
        value
    }
}

def main(): Unit \ IO = {
    println(clamp(15, 0, 10));
    println(clamp(-3, 0, 10));
    println(clamp(7, 0, 10))
}
