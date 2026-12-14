# KCL supports built-in `@` decorators on schemas and functional wrappers on lambdas.
@deprecated(version = "1.0", reason = "Use tripleV2 for new callers", strict = False)
schema LegacyTriple:
    factor: int = 3

triple = lambda x: int -> int {
    x * LegacyTriple {}.factor
}

traceCall = lambda operation, value: int, history: [int] -> {str:any} {
    {
        output = operation(value)
        history = history + [value]
    }
}

first = traceCall(triple, 4, [])
second = traceCall(triple, 7, first.history)
assert first.output == 12 and first.history == [4]
assert second.output == 21 and second.history == [4, 7]
