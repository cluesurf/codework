[indent=4]

probe_count : int = 0

def safe_divides (divisor : int, dividend : int) : bool
    return divisor != 0 and (dividend % divisor == 0)

def probe_side_effect () : bool
    probe_count += 1
    return true

init
    divides : bool = safe_divides (0, 10)
    skipped : bool = true or probe_side_effect ()
    print ("divides=%s skipped=%s probes=%d", divides.to_string (), skipped.to_string (), probe_count)
