def main(): Unit \ IO =
    let base = 10;
    let next = base + 5;
    let finalCount = region rc {
        let count = Ref.fresh(rc, 0);
        Ref.put(Ref.get(count) + 1, count);
        Ref.put(Ref.get(count) + 1, count);
        Ref.get(count)
    };
    println((base, next, finalCount))
