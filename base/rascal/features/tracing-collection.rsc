module TracingGC

// Rascal runs on the JVM tracing collector which reclaims unreachable graphs
data Link = link(str name, list[Link] next);

void createOrphanCycle() {
    // Becomes unreachable once this frame exits and is reclaimed by tracing GC
    map[str, str] orphanCycle = ("orphanA": "orphanB", "orphanB": "orphanA");
    assert orphanCycle["orphanA"] == "orphanB";
}

Link buildReachable() {
    Link tail = link("tail", []);
    Link middle = link("middle", [tail]);
    Link head = link("head", [middle]);
    createOrphanCycle();
    return head;
}
