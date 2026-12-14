use code;

sub MAIN(Str $input-file) {
    for $input-file.IO.lines -> $raw-line {
        my $trimmed = $raw-line.trim;
        next if $trimmed eq '' || $trimmed.starts-with('#');
        try {
            my $value = evaluate-line($trimmed);
            my $formatted = sprintf('%.6f', $value == 0e0 ?? 0e0 !! $value);
            $formatted = '0.000000' if $formatted eq '-0.000000';
            say "ok $formatted";
            CATCH {
                when EvalError { say "error {.tag}" }
                default { say "error syntax_error" }
            }
        }
    }
}
