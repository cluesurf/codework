#[derive(Debug)]
struct Stats {
    wins: u32,
    losses: u32,
}

fn main() {
    let mut stats = Stats { wins: 3, losses: 1 };
    let wins = &mut stats.wins;
    let losses = &mut stats.losses;
    *wins += 1;
    *losses += 1;
    println!("{stats:?}");
}
