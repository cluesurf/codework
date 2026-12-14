String grade(int score) {
    switch (score) {
        case 90..100: return 'A'
        case 80..89: return 'B'
        case 0..79: return 'C'
        default: return 'invalid'
    }
}

assert grade(95) == 'A'
assert grade(80) == 'B'
assert grade(65) == 'C'
println([grade(95), grade(80), grade(65)])
