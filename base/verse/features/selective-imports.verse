stats<public> := module:
    MinValue<public>(A : int, B : int) : int =
        if (A < B) then A else B

    MaxValue<public>(A : int, B : int) : int =
        if (A > B) then A else B

    AbsValue<public>(X : int) : int =
        if (X < 0) then -X else X

# Bind only the selected exports into local scope without importing AbsValue.
MinValue := stats.MinValue
MaxValue := stats.MaxValue

RunSelectiveImports() : tuple(int, int) =
    # Calling unqualified AbsValue(-3) is an unbound-identifier compile error.
    (MinValue(3, 7), MaxValue(3, 7))
