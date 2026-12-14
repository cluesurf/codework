sub swapValues($left is rw, $right is rw) {
    ($left, $right) = ($right, $left);
}

my Int $alpha = 10;
my Int $beta  = 25;
swapValues($alpha, $beta);
say "$alpha, $beta";
