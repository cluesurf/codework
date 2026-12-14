import ballerina/io;

class ChainNode {
    public final string value;
    public ChainNode? next = ();

    function init(string value) {
        self.value = value;
    }
}

function createOrphanCycle() {
    ChainNode orphanA = new ("orphanA");
    ChainNode orphanB = new ("orphanB");
    orphanA.next = orphanB;
    orphanB.next = orphanA;
}

public function main() {
    ChainNode head = new ("head");
    ChainNode middle = new ("middle");
    middle.next = new ("tail");
    head.next = middle;
    createOrphanCycle();
    // Tracing JVM GC reclaims unreachable orphanA <-> orphanB while head remains reachable.
    ChainNode? tail = middle.next;
    io:println(tail is ChainNode ? tail.value : "");
}
