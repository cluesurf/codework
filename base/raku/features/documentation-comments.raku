#| Doubles an integer input and returns the scaled value.
#| Takes an integer $n and returns 2 * $n.
sub double(Int $n --> Int) is export {
    $n * 2
}

say double(6);
say &double.WHY;
