// Local mutable state is confined to region `rc`, exposing a completely pure signature.
// Attempting to return `acc` out of `region rc` fails with a compile-time region-escape error.
def sumMutably(items: List[Int32]): Int32 =
    region rc {
        let acc = Ref.fresh(rc, 0);
        foreach (item <- items) {
            Ref.put(Ref.get(acc) + item, acc)
        };
        Ref.get(acc)
    }

def main(): Unit \ IO =
    println(sumMutably(List#{2, 4, 6}))
