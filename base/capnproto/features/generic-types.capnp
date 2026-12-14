@0xc955add4ac9515fa;

struct IntItem {
  value @0 :Int64;
}

struct ListQuery(T) {
  items @0 :List(T);
  fallback @1 :T;
}

interface SequenceOps {
  # Generic type parameters bind to pointer types such as structs or Text.
  firstOrDefault @0 [T] (items :List(T), fallback :T) -> (result :T);
}

const intQuery :ListQuery(IntItem) = (
  items = [(value = 10), (value = 20)],
  fallback = (value = 0)
);

const textQuery :ListQuery(Text) = (
  items = [],
  fallback = "none"
);
