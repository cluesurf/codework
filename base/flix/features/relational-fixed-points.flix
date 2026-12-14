def reachableFrom(start: Int32, edges: List[(Int32, Int32)]): Vector[Int32] =
    let facts = inject edges into Edge/2;
    let rules = #{
        Path(x, y) :- Edge(x, y).
        Path(x, z) :- Path(x, y), Edge(y, z).
    };
    query facts, rules select target from Path(start, target)

def main(): Unit \ IO =
    let acyclic = List#{(1, 2), (2, 3), (3, 4)};
    let cyclic = (4, 2) :: acyclic;
    println(reachableFrom(1, acyclic));
    println(reachableFrom(1, cyclic))
