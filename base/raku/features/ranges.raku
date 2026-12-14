sub sumEvenRange(Int $start, Int $end, Int $step --> Int) {
    ($start, $start + $step …^ * > $end).sum
}

say sumEvenRange(2, 10, 2);
say sumEvenRange(1, 9, 2);
