my Str $address = "Line 1
Line 2";

my @lines = $address.lines;
say @lines.elems;
say @lines.join(' | ');
