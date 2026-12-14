// Compile-time borrow checker permits concurrent reads and blocks aliasing writes
def add_borrowed(ref_a: [int], ref_b: [int]) -> int:
    return ref_a[0] + ref_b[0]

var score = [10]
let doubled = add_borrowed(score, score)
// Mutating score while borrowed inside add_borrowed is rejected at compile time
score[0] = 25
assert doubled == 20 and score[0] == 25
print(doubled)
