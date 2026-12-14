use v5.40;
use feature "class";
no warnings "experimental::class";

class Rectangle {
    field $width  :param :reader;
    field $height :param :reader;
    field $area   :reader;

    ADJUST {
        die "dimensions must be positive\n" if $width <= 0 || $height <= 0;
        $area = $width * $height;
    }
}

my $rect = Rectangle->new(width => 3, height => 6);
say join(", ", $rect->width(), $rect->height(), $rect->area());
try { Rectangle->new(width => -1, height => 4); }
catch ($error) { chomp $error; say $error; }
