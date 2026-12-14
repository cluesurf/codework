int stringLengthOrMinusOne(Object value) {
    if (value instanceof String) {
        String text = (String) value
        return text.length()
    }
    return -1
}

assert stringLengthOrMinusOne('hello') == 5
assert stringLengthOrMinusOne(42) == -1
println([stringLengthOrMinusOne('hello'), stringLengthOrMinusOne(42)])
