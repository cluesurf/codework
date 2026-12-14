fn bump_slot(counts: &mut [i32], mut get_index: impl FnMut() -> usize) {
    counts[get_index()] += 5;
}

fn main() {
    let mut counts = [10, 20];
    let mut call_counter = 0;
    bump_slot(&mut counts, || {
        call_counter += 1;
        1
    });
    assert_eq!(counts, [10, 25]);
    assert_eq!(call_counter, 1);
    println!("{counts:?} calls={call_counter}");
}
