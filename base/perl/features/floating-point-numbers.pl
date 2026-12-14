use v5.40;
use POSIX qw(Inf NaN isnan);

sub circle_area($radius) {
    return 3.141592653589793 * $radius * $radius;
}

my $infinity = Inf;
my $not_a_number = NaN;

say circle_area(2.5);
say $infinity;
say isnan($not_a_number) && ($not_a_number != $not_a_number) ? "true" : "false";
