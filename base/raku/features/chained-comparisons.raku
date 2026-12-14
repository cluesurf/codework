sub inRange(Numeric $score --> Bool) {
    0 < $score <= 100
}

say inRange(50);
say inRange(0);
say inRange(100);
