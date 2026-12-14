#[derive(Debug, PartialEq, Eq)]
struct Stats {
    wins: i32,
    losses: i32,
}

#[kani::proof]
fn verify_split_field_borrowing() {
    let mut stats = Stats { wins: 3, losses: 1 };
    let wins = &mut stats.wins;
    let losses = &mut stats.losses;

    *wins += 1;
    *losses += 1;
    assert_eq!(stats, Stats { wins: 4, losses: 2 });
}
