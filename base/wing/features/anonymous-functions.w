let makeAdder = (step: num): (num): num => {
  return (x: num): num => {
    return x + step;
  };
};

let addFive = makeAdder(5);
assert(addFive(7) == 12);
