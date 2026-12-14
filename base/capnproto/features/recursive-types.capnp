@0xde1f42b16d352a5c;

struct IntList {
  union {
    empty @0 :Void;
    cons :group {
      head @1 :Int64;
      tail @2 :IntList;
    }
  }
}

interface ListMath {
  sumList @0 (list :IntList) -> (sum :Int64);
}

const oneTwoThree :IntList = (
  cons = (head = 1, tail = (
    cons = (head = 2, tail = (
      cons = (head = 3, tail = (empty = void))
    ))
  ))
);

const expectedSum :Int64 = 6;
