def pairIdentity(): (Int32, String) =
    let id = x -> x;
    (id(42), id("ok"))

def main(): Unit \ IO =
    println(pairIdentity())
