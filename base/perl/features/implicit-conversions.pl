use v5.40;
use Scalar::Util qw(blessed);

package Meters {
    use overload
        '""'     => sub ($self, @) { return "$self->{amount}m"; },
        "0+"     => sub ($self, @) { return $self->{amount}; },
        fallback => 1;

    sub new($class, $amount) { return bless { amount => $amount + 0 }, $class; }
}

sub walk_distance($distance) {
    my $meters = blessed($distance) && $distance->isa("Meters")
        ? $distance
        : Meters->new($distance);
    return "$meters";
}

say walk_distance(5);
say walk_distance(Meters->new(12));
