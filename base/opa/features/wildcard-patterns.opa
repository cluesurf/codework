function 'b middle(('a, 'b, 'c) triple) {
  match (triple) {
    case (_, y, _): y
  }
}

middleNumber = middle((1, 42, 9));
middleLetter = middle(("a", "b", "c"));

println("{middleNumber}, {middleLetter}");
