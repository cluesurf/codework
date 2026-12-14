base = 10;

function int addBase(int x) {
  x + base
}

function int runCaller() {
  base = 100;
  addBase(5)
}

println("{runCaller()}");
