class Node {
    public final value:String;
    public var next:Null<Node>;

    public function new(value:String, ?next:Node) {
        this.value = value;
        this.next = next;
    }
}

class Main {
    static function makeOrphanCycle():Void {
        final orphanA = new Node("a");
        final orphanB = new Node("b", orphanA);
        orphanA.next = orphanB;
    }

    static function main() {
        final head = new Node("head", new Node("middle", new Node("tail")));
        makeOrphanCycle();
        #if cpp
        cpp.vm.Gc.run(true);
        #elseif hl
        hl.Gc.major();
        #elseif jvm
        java.lang.System.gc();
        #end
        if (head.next != null && head.next.next != null) {
            trace(head.next.next.value);
        }
    }
}
