# Rakudo on MoarVM dynamically specializes and JIT-compiles hot loops
# via Spesh and the MoarVM expression JIT during execution.

sub sum-step(Int:D $limit --> Int) {
    my int $index = 1;
    my Int $total = 0;
    while $index <= $limit {
        $total += $index;
        $index += 1;
    }
    $total
}

say sum-step(100_000);
say $*VM.config<have_jit> // 1;
