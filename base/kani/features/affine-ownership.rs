struct Ticket(u32);

fn redeem(ticket: Ticket) -> String {
    format!("redeemed-{}", ticket.0)
}

#[kani::proof]
fn verify_affine_ownership() {
    let _unused = Ticket(7); // affine values may be dropped without explicit consumption
    let ticket = Ticket(42);
    let receipt = redeem(ticket);
    // Calling `redeem(ticket)` again fails compilation (E0382: use of moved value).
    assert_eq!(receipt, "redeemed-42");
}
