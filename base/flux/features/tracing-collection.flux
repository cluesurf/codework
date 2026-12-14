import "array"

buildGraphs = () => {
    tail = { label: "tail" }
    middle = { label: "middle", next: tail }
    head = { label: "head", next: middle }
    // Unreachable allocations created in this scope are reclaimed by the tracing GC.
    orphan = { a: { id: 1 }, b: { id: 2 } }
    return head
}

chain = buildGraphs()
array.from(rows: [{ head: chain.label, tail: chain.next.next.label }])
    |> yield(name: "live_chain")
