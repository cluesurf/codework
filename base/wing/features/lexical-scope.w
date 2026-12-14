let base = 10;

let addBase = (x: num): num => {
  return x + base;
};

let runCaller = (): num => {
  let base = 100;
  return addBase(5) + (base - base);
};

assert(runCaller() == 15);
