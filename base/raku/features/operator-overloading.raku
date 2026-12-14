class Vec2 {
    has Numeric $.x;
    has Numeric $.y;
    method Str { "Vec2($.x, $.y)" }
}

multi sub infix:<+>(Vec2 $left, Vec2 $right --> Vec2) {
    Vec2.new(x => $left.x + $right.x, y => $left.y + $right.y)
}

my $result = Vec2.new(x => 1, y => 2) + Vec2.new(x => 3, y => 4);
say $result;
