// Scoped region prevents mutable references from escaping their lifetime
def sumSlice(view: Vector[Int32]): Int32 =
    Vector.foldLeft((acc, x) -> acc + x, 0, view)

def main(): Unit \ IO =
    let (total, len) = region rc {
        let items = MutList.empty(rc);
        MutList.push!(2, items);
        MutList.push!(4, items);
        MutList.push!(6, items);
        let total = sumSlice(MutList.toVector(items));
        MutList.push!(8, items);
        (total, MutList.length(items))
    };
    println("sum=${total} len=${len}")
