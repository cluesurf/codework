use code;

sub MAIN(Str $input-ppm, Str $output-pgm, Int $out-width, Int $out-height, Int $workers = 1) {
    my $bytes = $input-ppm.IO.slurp(:bin);
    my %summary = process-ppm($bytes, $out-width, $out-height);
    my $header = "P5\n$out-width $out-height\n255\n".encode('ascii');
    $output-pgm.IO.spurt($header ~ %summary<pixels>, :bin);
    say sprintf(
        "dimensions %dx%d min %d max %d mean %.4f sum %d",
        $out-width,
        $out-height,
        %summary<minimum-pixel>,
        %summary<maximum-pixel>,
        %summary<mean-pixel>,
        %summary<pixel-sum>,
    );
}
