rule ShortCircuitSafeDivide
{
    strings:
        $expensive = /([a-z]+){1,4}-probe/
    condition:
        // Left operand short-circuits division by zero and skips $expensive on true
        (filesize >= 4 and not (uint32(0) != 0 and (10 % uint32(0) == 0))) and
        (true or $expensive)
}
