func addOne(x : Int) : Int { x + 1 };
func square(x : Int) : Int { x * x };

func applyAll(operations : [Int -> Int], initial : Int) : Int {
  var current : Int = initial;
  for (operation in operations.vals()) {
    current := operation(current);
  };
  current
};

let pipeline : [Int -> Int] = [addOne, square];
assert (applyAll(pipeline, 3) == 16);
