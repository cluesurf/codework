class Point {
    has Int $.x;
    has Int $.y;
}

sub unpack(Point $ (:$x, :$y), ($name, $score) --> Str) {
    "x=$x, y=$y, name=$name, score=$score"
}

my $point = Point.new(x => 3, y => 4);
my $pair  = ('Ada', 42);
say unpack($point, $pair);
