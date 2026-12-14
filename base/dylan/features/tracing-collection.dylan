define class <node> (<object>)
  constant slot label :: <string>, required-init-keyword: label:;
  slot next-node :: false-or(<node>) = #f, init-keyword: next:;
end class;

define function build-orphan-cycle () => ()
  let orphan-a = make(<node>, label: "a");
  let orphan-b = make(<node>, label: "b", next: orphan-a);
  orphan-a.next-node := orphan-b;
end function;

let tail = make(<node>, label: "tail");
let head = make(<node>, label: "head", next: make(<node>, label: "middle", next: tail));
build-orphan-cycle();
collect-garbage(); // reclaims orphan-a <-> orphan-b while head chain survives
head.next-node.next-node.label; // "tail"
