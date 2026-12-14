def scopedSum(): Int32 \ IO =
    region outer {
        let left = Ref.fresh(outer, 0);
        let right = Ref.fresh(outer, 0);
        region group {
            spawn Ref.put(2 * 21, left) @ group;
            spawn Ref.put(1 + 1, right) @ group
        };
        Ref.get(left) + Ref.get(right)
    }

def main(): Unit \ IO =
    println(scopedSum())
