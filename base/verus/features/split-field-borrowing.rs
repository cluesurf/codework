use vstd::prelude::*;

verus! {

#[derive(Debug, PartialEq, Eq)]
pub struct Stats {
    pub wins: u32,
    pub losses: u32,
}

pub fn increment_both(wins: &mut u32, losses: &mut u32)
    requires
        *old(wins) < u32::MAX,
        *old(losses) < u32::MAX,
    ensures
        *wins == *old(wins) + 1,
        *losses == *old(losses) + 1,
{
    *wins = *wins + 1;
    *losses = *losses + 1;
}

pub fn record_split_round(stats: &mut Stats)
    requires
        old(stats).wins < u32::MAX,
        old(stats).losses < u32::MAX,
    ensures
        stats.wins == old(stats).wins + 1,
        stats.losses == old(stats).losses + 1,
{
    let wins_ref = &mut stats.wins;
    let losses_ref = &mut stats.losses;
    increment_both(wins_ref, losses_ref);
}

} // verus!

fn main() {
    let mut stats = Stats { wins: 3, losses: 1 };
    record_split_round(&mut stats);
    assert_eq!(stats, Stats { wins: 4, losses: 2 });
}
