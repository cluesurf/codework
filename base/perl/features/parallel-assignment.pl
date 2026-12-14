use v5.40;

sub swap_pair($left, $right) {
    ($left, $right) = ($right, $left);
    return ($left, $right);
}

my ($a, $b) = (1, 2);
($a, $b) = ($b, $a);
say "$a, $b";
say join(", ", swap_pair(1, 2));
