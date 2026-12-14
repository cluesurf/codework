fn next_slot(call_counter: &mut int) -> int {
    *call_counter = *call_counter + 1;
    return 1;
}

fn bump_slot(counts: &mut [int], call_counter: &mut int) {
    counts[next_slot(call_counter)] += 5;
}
