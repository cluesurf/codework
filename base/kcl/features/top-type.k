describeAny = lambda value: any -> str {
    str(value).lower() if typeof(value) == "bool" else str(value)
}

assert describeAny(42) == "42"
assert describeAny("ok") == "ok"
assert describeAny(True) == "true"
