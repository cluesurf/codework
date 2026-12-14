def secondValue(pair: (a, b)): b =
    let (_, second) = pair;
    second

def main(): Unit \ IO =
    println(secondValue((10, 42)));
    println(secondValue(("skip", "keep")))
