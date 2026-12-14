def deriveVersion(base: Chain[Int32], item: Int32): (Chain[Int32], Chain[Int32]) =
    let next = Chain.snoc(base, item);
    (base, next)

def main(): Unit \ IO =
    let base = Chain#{1, 2, 3};
    let (original, updated) = deriveVersion(base, 4);
    println((Chain.toList(original), Chain.toList(updated)))
