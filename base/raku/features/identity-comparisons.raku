class Node {
    has Int $.value;
}

multi sub infix:<==>(Node $left, Node $right --> Bool) {
    $left.value == $right.value
}

my $first  = Node.new(value => 1);
my $second = Node.new(value => 1);
my $same   = $first;

say ($first == $second, $first == $same).join(', ');
say ($first === $same, $first === $second).join(', ');
