// Flix's redundancy checker rejects unused local bindings at compile time.
// Leaving `let extra = width + height;` unread fails compilation until discarded with `_`.
def computeArea(width: Int32, height: Int32): Int32 =
    let _extra = width + height;
    width * height

def main(): Unit \ IO =
    println(computeArea(6, 7))
