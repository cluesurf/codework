sub applyTwice(&operation, Int $value --> Int) {
    operation(operation($value))
}

say applyTwice(-> $x { $x + 3 }, 4);
say applyTwice(* * 2, 3);
