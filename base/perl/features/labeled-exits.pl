use v5.40;

sub find_cell($grid, $target) {
    my ($found_row, $found_col) = (-1, -1);
    OUTER: for my $row (0 .. $#$grid) {
        for my $col (0 .. $#{ $grid->[$row] }) {
            if ($grid->[$row][$col] == $target) {
                ($found_row, $found_col) = ($row, $col);
                last OUTER;
            }
        }
    }
    return ($found_row, $found_col);
}

say join(", ", find_cell([[1, 2, 3], [4, 5, 6]], 5));
say join(", ", find_cell([[1, 2], [3, 4]], 9));
