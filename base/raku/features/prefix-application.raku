sub computeScaled(Numeric $a, Numeric $b, Numeric $c --> Numeric) {
    infix:<*>(infix:<+>($a, $b), $c)
}

say computeScaled(3, 4, 5);
say computeScaled(2, 6, 3);
