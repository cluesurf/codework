# Authored from upstream Proto Language documentation awaiting maintainer execution verification.
# Sieve of Eratosthenes with optional Proto Language prime-length DNA segment construction.

from proto_language.constraint import gc_content_constraint
from proto_language.core import Constraint, Construct, Segment


def prime_sieve_summary(limit: int) -> tuple[int, int, int]:
    if limit < 2:
        return (0, 0, 0)

    flags = bytearray(b"\x01") * (limit + 1)
    flags[0] = 0
    flags[1] = 0

    factor = 2
    while factor * factor <= limit:
        if flags[factor]:
            multiple = factor * factor
            step = factor
            while multiple <= limit:
                flags[multiple] = 0
                multiple += step
        factor += 1

    count = 0
    last_prime = 0
    total_sum = 0
    for candidate in range(2, limit + 1):
        if flags[candidate]:
            count += 1
            last_prime = candidate
            total_sum += candidate

    return (count, last_prime, total_sum)


def build_prime_length_construct(limit: int) -> tuple[Construct, Constraint]:
    _, last_prime, _ = prime_sieve_summary(limit)
    length = last_prime if last_prime >= 2 else 2
    segment = Segment(length=length, sequence_type="dna")
    construct = Construct([segment])
    gc_rule = Constraint(
        inputs=[segment],
        function=gc_content_constraint,
        function_config={"min_gc": 40, "max_gc": 60},
    )
    return (construct, gc_rule)
