String classify(int temperature) {
    final String tier = temperature >= 30 ? 'hot' : (temperature >= 15 ? 'mild' : 'cold')
    return tier
}

assert classify(32) == 'hot'
assert classify(20) == 'mild'
assert classify(5) == 'cold'
println([classify(32), classify(20), classify(5)])
