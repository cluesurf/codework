sub lastTwo(@values) {
    (@values[*-1], @values[*-2])
}

my @values = 10, 20, 30, 40, 50;
say lastTwo(@values).join(', ');
