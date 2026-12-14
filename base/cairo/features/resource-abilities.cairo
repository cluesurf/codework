// Omitting both `Copy` and `Drop` turns `Coin` into a linear resource;
// adding `#[derive(starknet::Store)]` allows storage without enabling copy or discard.
struct Coin {
    amount: u64,
}

fn merge_coins(first: Coin, second: Coin) -> Coin {
    let Coin { amount: left } = first;
    let Coin { amount: right } = second;
    Coin { amount: left + right }
}

fn main() {
    let combined = merge_coins(Coin { amount: 10 }, Coin { amount: 25 });
    // Discarding `combined` silently fails compilation because `Coin` has no `Drop` trait.
    let Coin { amount } = combined;
    assert_eq!(amount, 35);
}
