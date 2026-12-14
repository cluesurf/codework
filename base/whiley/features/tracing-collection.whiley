type Node is {int id, &Node|null next}

method buildAndDropCycle() -> (int headId):
    &Node tail = new {id: 3, next: null}
    &Node middle = new {id: 2, next: tail}
    &Node head = new {id: 1, next: middle}
    // Unreachable cycle eligible for tracing GC on JVM/JS backends
    &Node orphanA = new {id: 10, next: null}
    &Node orphanB = new {id: 11, next: orphanA}
    (*orphanA).next = orphanB
    return (*head).id
