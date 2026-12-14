func summarize() : Nat {
  let count = 42;
  let scores = [1.5, 2.5];
  count + scores.size()
};

assert (summarize() == 44);
