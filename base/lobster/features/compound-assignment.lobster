// Compound += evaluates the target index expression exactly once
var call_counter = 0

def bump_slot(counts: [int], get_index):
    counts[get_index()] += 5

let counts = [10, 20, 30]
bump_slot(counts):
    call_counter++
    1

assert counts[1] == 25 and call_counter == 1
print(counts)
