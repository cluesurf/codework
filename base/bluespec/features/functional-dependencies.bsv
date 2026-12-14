import List::*;

typedef struct { List#(Int#(32)) items; } IntList;

typeclass Collection#(type c, type e) dependencies (c determines e);
    function e firstElement(c container);
endtypeclass

instance Collection#(IntList, Int#(32));
    function Int#(32) firstElement(IntList box) = List::head(box.items);
endinstance

Int#(32) first = firstElement(IntList { items: cons(8, cons(9, nil)) }); // 8
