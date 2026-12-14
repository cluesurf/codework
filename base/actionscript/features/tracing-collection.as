package demo {
    import flash.system.System;

    public class GcDemo {
        public static function main():void {
            var head:Object = { name: "head", next: { name: "middle", next: { name: "tail" } } };
            var orphanA:Object = {};
            var orphanB:Object = { peer: orphanA };
            orphanA.peer = orphanB;
            orphanA = null;
            orphanB = null;
            System.gc(); // mark-and-sweep reclaims orphan cycle while head chain survives
            trace(head.next.next.name); // tail
        }
    }
}
