class GraphNode extends Object;

var GraphNode NextNode;

function BuildGraphs() {
    local GraphNode Head, Middle, Tail;
    local GraphNode OrphanA, OrphanB;
    Head = new class'GraphNode';
    Middle = new class'GraphNode';
    Tail = new class'GraphNode';
    Head.NextNode = Middle;
    Middle.NextNode = Tail;
    OrphanA = new class'GraphNode';
    OrphanB = new class'GraphNode';
    OrphanA.NextNode = OrphanB;
    OrphanB.NextNode = OrphanA;
    OrphanA = none;
    OrphanB = none;
}
