fn bump_slot(counts: mut [int], get_index: fn() -> int) {
    counts[get_index()] += 5;
}

fn main() {
    let mut counts = [10, 20];
    let mut call_counter: int = 0;
    let get_index = () => {
        call_counter += 1;
        return 1;
    };
    bump_slot(counts, get_index);
    print(counts);
    print(call_counter);
}
