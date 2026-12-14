sub split-items(@items) {
    my ($head, @tail) = @items;
    ($head, @tail)
}

my ($head, @tail) = 10, 20, 30, 40;
say "head=$head tail={@tail.raku}";

my ($single, @empty) = split-items([7]);
say "head=$single tail={@empty.raku}";
