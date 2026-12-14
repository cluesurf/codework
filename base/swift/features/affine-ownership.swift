struct Ticket: ~Copyable {
    let id: Int
}

func redeem(_ ticket: consuming Ticket) -> String {
    "redeemed-\(ticket.id)"
}

func processTickets() -> String {
    let unused = Ticket(id: 1)
    _ = unused

    let ticket = Ticket(id: 42)
    return redeem(ticket)
    // redeem(ticket) fails compilation: 'ticket' consumed more than once
}

print(processTickets())
