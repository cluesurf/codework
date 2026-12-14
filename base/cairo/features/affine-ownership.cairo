#[derive(Drop)]
struct Ticket {
    id: u32,
}

fn redeem(ticket: Ticket) -> ByteArray {
    format!("redeemed-{}", ticket.id)
}

fn main() {
    let ticket = Ticket { id: 42 };
    assert_eq!(redeem(ticket), "redeemed-42");
    // Reusing `ticket` after moving fails at compile time (`Variable was previously moved`).

    // Dropping an unused affine `Ticket` is allowed because `Drop` is derived.
    let _unused = Ticket { id: 99 };
}
