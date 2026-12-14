use code;

sub MAIN(Str $input-file) {
    my @tokens = $input-file.IO.slurp.words;
    my Int $size = @tokens[0].Int;
    my Int $cells = $size * $size;
    my array[num64] $left = array[num64].new;
    my array[num64] $right = array[num64].new;
    if $cells > 0 {
        $left[$cells - 1] = 0e0;
        $right[$cells - 1] = 0e0;
    }
    for ^$cells -> $index {
        $left[$index] = @tokens[1 + $index].Num;
        $right[$index] = @tokens[1 + $cells + $index].Num;
    }

    my %summary = multiply-matrices($size, $left, $right);
    say "size {%summary<size>}";
    say sprintf("trace %.6f", %summary<trace>);
    say sprintf("sum %.6f", %summary<total>);
    say sprintf("corners %.6f %.6f %.6f", %summary<first-corner>, %summary<middle-corner>, %summary<last-corner>);
}
