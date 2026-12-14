String classifyScore(int score) {
    switch (score) {
        case 100: return 'perfect'
        case 80..99: return 'strong'
        case 60..79: return 'passing'
        default: return 'retry'
    }
}

assert classifyScore(100) == 'perfect'
assert classifyScore(88) == 'strong'
assert classifyScore(65) == 'passing'
assert classifyScore(42) == 'retry'
println([classifyScore(100), classifyScore(88), classifyScore(65), classifyScore(42)])
