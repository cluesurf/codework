sub find-in-grid(@grid, Int $target) {
    my ($found-row, $found-column) = -1, -1;
    OUTER: for @grid.kv -> $row-index, @row {
        for @row.kv -> $column-index, $cell {
            if $cell == $target {
                ($found-row, $found-column) = $row-index, $column-index;
                last OUTER;
            }
        }
    }
    ($found-row, $found-column)
}

say find-in-grid([[1, 2, 3], [4, 5, 6]], 5).join(', ');
say find-in-grid([[1, 2], [3, 4]], 9).join(', ');
