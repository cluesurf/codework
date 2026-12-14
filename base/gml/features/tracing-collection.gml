var tail = { name: "tail", next: undefined };
var middle = { name: "middle", next: tail };
var head = { name: "head", next: middle };

var orphanA = { next: undefined };
var orphanB = { next: orphanA };
orphanA.next = orphanB;
var orphan_ref = weak_ref_create(orphanA);
orphanA = undefined;
orphanB = undefined;

gc_collect();
var head_alive = (head.next.next.name == "tail");
var orphan_alive = weak_ref_alive(orphan_ref);
