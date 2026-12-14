def threadedSum(left: List[Int32], right: List[Int32]): Int32 \ IO =
    region outer {
        let leftSlot = Ref.fresh(outer, 0);
        let rightSlot = Ref.fresh(outer, 0);
        region workers {
            spawn Ref.put(List.sum(left), leftSlot) @ workers;
            spawn Ref.put(List.sum(right), rightSlot) @ workers
        };
        Ref.get(leftSlot) + Ref.get(rightSlot)
    }

def main(): Unit \ IO =
    println(threadedSum(List#{1, 2, 3}, List#{4, 5, 6}))
