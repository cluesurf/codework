<cfscript>
struct function buildReachable() {
    var tail = { label: "tail" };
    var middle = { label: "middle", next: tail };
    var orphanA = { label: "orphanA" };
    var orphanB = { label: "orphanB", next: orphanA };
    orphanA.next = orphanB;
    // orphanA <-> orphanB becomes unreachable and is reclaimed by JVM tracing GC
    return { label: "head", next: middle };
}

head = buildReachable();
createObject("java", "java.lang.System").gc();
writeOutput(head.label & " -> " & head.next.label & " -> " & head.next.next.label);
</cfscript>
