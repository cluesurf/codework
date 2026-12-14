rule ImmutableRuleBindings
{
    meta:
        base = 10
        derived = 15
    strings:
        $marker = "STEP"
    condition:
        // Rule bindings and string patterns are immutable across evaluation
        (10 + 5 == 15) and #marker == 2
}
