access(all) contract EscrowStateMachine {
    access(all) enum State: UInt8 {
        access(all) case created
        access(all) case funded
        access(all) case released
        access(all) case refunded
    }

    access(all) let buyer: Address
    access(all) let seller: Address
    access(all) let arbiter: Address
    access(all) let amount: UInt64
    access(all) var state: State

    init(buyerAddress: Address, sellerAddress: Address, arbiterAddress: Address, escrowAmount: UInt64) {
        self.buyer = buyerAddress
        self.seller = sellerAddress
        self.arbiter = arbiterAddress
        self.amount = escrowAmount
        self.state = State.created
    }

    access(all) fun fund(caller: Address, depositAmount: UInt64) {
        pre {
            self.state == State.created: "invalid_transition"
            caller == self.buyer: "unauthorized"
            depositAmount == self.amount: "invalid_amount"
        }
        self.state = State.funded
    }

    access(all) fun release(caller: Address) {
        pre {
            self.state == State.funded: "invalid_transition"
            caller == self.buyer || caller == self.arbiter: "unauthorized"
        }
        self.state = State.released
    }

    access(all) fun refund(caller: Address) {
        pre {
            self.state == State.funded: "invalid_transition"
            caller == self.seller || caller == self.arbiter: "unauthorized"
        }
        self.state = State.refunded
    }
}
