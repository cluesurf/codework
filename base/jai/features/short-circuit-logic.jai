#import "Basic";

probe_count := 0;

probe_side_effect :: () -> bool {
    probe_count += 1;
    return true;
}

safe_divides :: (divisor: int, dividend: int) -> bool {
    return divisor != 0 && (dividend % divisor == 0);
}

main :: () {
    divides := safe_divides(0, 10);
    skipped := true || probe_side_effect();
    print("divides=% skipped=% probe_count=%\n", divides, skipped, probe_count);
}
