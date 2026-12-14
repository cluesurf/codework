sub increment(Int $x --> Int) { $x + 1 }
sub square(Int $x --> Int)    { $x * $x }

my &square-after-increment = &square ∘ &increment;
say square-after-increment(4);
say square-after-increment(6);
