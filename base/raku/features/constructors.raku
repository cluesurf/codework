class Rectangle {
    has Numeric $.width  is required;
    has Numeric $.height is required;
    has Numeric $.area;

    submethod TWEAK {
        die 'dimensions must be positive' if $!width <= 0 || $!height <= 0;
        $!area = $!width * $!height;
    }
}

my $rectangle = Rectangle.new(width => 3, height => 6);
say "{$rectangle.width}, {$rectangle.height}, {$rectangle.area}";

try {
    Rectangle.new(width => -1, height => 4);
    CATCH { default { say .message } }
}
