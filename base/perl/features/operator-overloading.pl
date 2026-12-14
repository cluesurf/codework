use v5.40;

package Vec2 {
    use overload
        "+"      => \&add,
        '""'     => sub ($self, @) { return "Vec2($self->{x}, $self->{y})"; },
        fallback => 1;

    sub new($class, $x, $y) { return bless { x => $x, y => $y }, $class; }

    sub add($self, $other, $) {
        return Vec2->new($self->{x} + $other->{x}, $self->{y} + $other->{y});
    }
}

my $sum = Vec2->new(1, 2) + Vec2->new(3, 4);
say $sum;
