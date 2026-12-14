use v5.40;

sub add_one($n) { return $n + 1; }
sub square($n)  { return $n * $n; }

sub apply_all($steps, $value) {
    my $current = $value;
    for my $step (@$steps) {
        $current = $step->($current);
    }
    return $current;
}

my @pipeline = (\&add_one, \&square);
say apply_all(\@pipeline, 3);
