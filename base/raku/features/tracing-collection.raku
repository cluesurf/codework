class Node {
    has Str  $.value;
    has Node $.next is rw;
}

my $tail   = Node.new(value => 'tail');
my $middle = Node.new(value => 'middle', next => $tail);
my $head   = Node.new(value => 'head',   next => $middle);

{
    my $orphan-a = Node.new(value => 'orphan-a');
    my $orphan-b = Node.new(value => 'orphan-b', next => $orphan-a);
    $orphan-a.next = $orphan-b;
}

# MoarVM's tracing GC reclaims unreachable cycles while keeping $head live.
say $head.next.next.value;
