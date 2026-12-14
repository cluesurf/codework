def classifyScore(int score) {
    switch (score) {
        case 100:    return 'perfect'
        case 80..99: return 'strong'
        case 60..79: return 'passing'
        default:     return 'retry'
    }
}

def results = g.inject(100, 88, 65, 42)
    .map { classifyScore(it.get() as int) }
    .toList()
assert results == ['perfect', 'strong', 'passing', 'retry']
