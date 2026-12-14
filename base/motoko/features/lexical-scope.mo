let base : Int = 10;

func addBase(x : Int) : Int {
  x + base
};

func invokeFromInnerScope() : Int {
  let base : Int = 100;
  ignore base;
  addBase(5)
};

assert (invokeFromInnerScope() == 15);
