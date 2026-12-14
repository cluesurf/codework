def middle(triple: (a, b, c)): b =
    match triple {
        case (_, y, _) => y
    }

def main(): Unit \ IO =
    println(middle((1, 42, 9)));
    println(middle(("a", "b", "c")))
