def measureScopes() {
    def total := 10
    var innerTotal := 0
    {
        def total := 25
        innerTotal := total
    }
    return [innerTotal, total]
}

println(measureScopes())
