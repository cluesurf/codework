defineReplace(clamp) {
    value = $$1
    low = $$2
    high = $$3

    lessThan(value, $$low) {
        return($$low)
    } else:greaterThan(value, $$high) {
        return($$high)
    } else {
        return($$value)
    }
}

message($$clamp(5, 10, 20))
message($$clamp(25, 10, 20))
message($$clamp(15, 10, 20))
