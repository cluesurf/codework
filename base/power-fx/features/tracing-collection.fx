// Power Fx executes on a managed tracing-GC runtime (.NET CLR or JavaScript)
// Reachable record chains survive while unreferenced intermediate records are reclaimed
head =
    With(
        {
            orphanA: { name: "orphanA", peer: "orphanB" },
            orphanB: { name: "orphanB", peer: "orphanA" }
        },
        {
            value: "head",
            next: {
                value: "middle",
                next: { value: "tail", next: Blank() }
            }
        }
    );

// orphanA and orphanB leave scope and become eligible for tracing GC
tailValue = head.next.next.value; // "tail"
