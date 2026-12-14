// Power Fx infers table, element, and numeric types from each initializer
doubledSum =
    With(
        {
            numbers: [1, 2, 3]
        },
        With(
            {
                doubled: ForAll(numbers, Value * 2)
            },
            Sum(doubled, Value)
        )
    ); // 12
