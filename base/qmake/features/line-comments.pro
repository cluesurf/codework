# Multiplies the input integer by two using QMake arithmetic
defineReplace(doubleValue) {
    n = $$1
    doubled = $$num_add($$n, $$n)
    return($$doubled) # returns 2 * n to the caller
}

result = $$doubleValue(21)
message($$result)
