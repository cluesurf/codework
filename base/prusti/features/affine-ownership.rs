struct Ticket(u32);

fn redeem(ticket: Ticket) -> String {
    format!("redeemed-{}", ticket.0)
}

fn main() {
    let _unused = Ticket(99); // implicit discard is permitted under affine ownership
    let ticket = Ticket(42);
    assert_eq!(redeem(ticket), "redeemed-42");
    // Calling `redeem(ticket)` again fails compilation (E0382: use of moved value).
}
