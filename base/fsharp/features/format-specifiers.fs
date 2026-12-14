let formatRow (label: string) (value: float) =
    $"%-6s{label}=%.2f{value}"

printfn "%s" (formatRow "pi" 3.14159)
printfn "%s" (formatRow "e" 2.71828)
