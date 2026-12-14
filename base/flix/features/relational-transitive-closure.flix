def closureFrom(start: String, edges: List[(String, String)]): Vector[String] =
    let facts = inject edges into Next/2;
    let rules = #{
        Reach(x, y) :- Next(x, y).
        Reach(x, z) :- Reach(x, y), Next(y, z).
    };
    query facts, rules select target from Reach(start, target)

def isAcyclic(edges: List[(String, String)]): Bool =
    let facts = inject edges into Next/2;
    let rules = #{
        Reach(x, y) :- Next(x, y).
        Reach(x, z) :- Reach(x, y), Next(y, z).
        Cycle(x)    :- Reach(x, x).
    };
    Vector.isEmpty(query facts, rules select x from Cycle(x))

def main(): Unit \ IO =
    let chain = List#{("A", "B"), ("B", "C"), ("C", "D")};
    println(closureFrom("A", chain));
    println(isAcyclic(chain));
    println(isAcyclic(("D", "A") :: chain))
