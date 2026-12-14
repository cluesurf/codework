func totalChars(words : [Text]) : Nat {
  var total : Nat = 0;
  for (word in words.vals()) {
    total += word.size();
  };
  total
};

assert (totalChars(["ant", "bear", "cat"]) == 10);
assert (totalChars([]) == 0);
