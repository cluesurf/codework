unit module code;

sub multiply-matrices(Int:D $size, array[num64] $left, array[num64] $right) is export {
    my array[num64] $product = array[num64].new;
    $product[$size * $size - 1] = 0e0 if $size > 0;

    my int $row = 0;
    while $row < $size {
        my int $row-offset = $row * $size;
        my int $inner = 0;
        while $inner < $size {
            my num64 $left-value = $left[$row-offset + $inner];
            my int $inner-offset = $inner * $size;
            my int $column = 0;
            while $column < $size {
                $product[$row-offset + $column] =
                    $product[$row-offset + $column] + $left-value * $right[$inner-offset + $column];
                $column += 1;
            }
            $inner += 1;
        }
        $row += 1;
    }

    my num64 $trace = 0e0;
    my num64 $total = 0e0;
    for ^$size -> $index {
        $trace += $product[$index * $size + $index];
    }
    for ^($size * $size) -> $index {
        $total += $product[$index];
    }

    my int $middle = $size div 2;
    {
        size          => $size,
        trace         => $trace,
        total         => $total,
        first-corner  => $product[0],
        middle-corner => $product[$middle * $size + $middle],
        last-corner   => $product[$size * $size - 1],
    }
}
