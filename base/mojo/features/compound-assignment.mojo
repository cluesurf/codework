from std.collections import List


fn get_index(mut call_counter: Int) -> Int:
    call_counter += 1
    return 1


fn bump_slot(mut counts: List[Int], mut call_counter: Int):
    counts[get_index(call_counter)] += 5


fn main():
    var counts: List[Int] = [10, 20]
    var call_counter = 0
    bump_slot(counts, call_counter)
    print(counts[0], counts[1], call_counter)
