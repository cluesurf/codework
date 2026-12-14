sub swap($first is copy, $second is copy) {
    ($first, $second) = ($second, $first);
    ($first, $second)
}

my ($a, $b) = 1, 2;
($a, $b) = ($b, $a);
say "$a, $b";
say swap(1, 2).join(', ');
