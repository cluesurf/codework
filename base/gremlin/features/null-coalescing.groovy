int resolveTimeout(Integer configured) {
    configured != null ? configured : 30
}

assert resolveTimeout(null) == 30
assert resolveTimeout(0) == 0
assert resolveTimeout(45) == 45
