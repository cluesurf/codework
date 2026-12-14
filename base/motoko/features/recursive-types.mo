type IntList = {
  #empty;
  #cons : (Int, IntList);
};

func sumList(list : IntList) : Int {
  switch (list) {
    case (#empty) { 0 };
    case (#cons(head, tail)) { head + sumList(tail) };
  }
};

let sample : IntList = #cons(1, #cons(2, #cons(3, #empty)));
assert (sumList(sample) == 6);
assert (sumList(#empty) == 0);
