func blockScopeDemo() : (Int, Int) {
  let total : Int = 10;
  let innerTotal : Int = do {
    let total : Int = 25;
    total
  };
  (innerTotal, total)
};

assert (blockScopeDemo() == (25, 10));
