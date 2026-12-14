rule BooleanLogicCheck
{
    condition:
        // Distinct boolean literals true/false with logical not, and, or
        (true and not false) and not (not true or false)
}
