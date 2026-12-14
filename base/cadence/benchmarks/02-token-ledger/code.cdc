access(all) contract TokenLedger {
    access(all) let owner: Address
    access(all) var totalSupply: UInt64
    access(self) let balances: {Address: UInt64}

    init(ownerAddress: Address) {
        self.owner = ownerAddress
        self.totalSupply = 0
        self.balances = {}
    }

    access(all) view fun balanceOf(account: Address): UInt64 {
        return self.balances[account] ?? 0
    }

    access(all) fun mint(caller: Address, recipient: Address, amount: UInt64) {
        pre {
            caller == self.owner: "unauthorized"
            amount > 0: "zero_amount"
        }
        post {
            self.totalSupply == before(self.totalSupply) + amount: "supply_mismatch"
        }
        let current = self.balances[recipient] ?? 0
        self.balances[recipient] = current + amount
        self.totalSupply = self.totalSupply + amount
    }

    access(all) fun transfer(sender: Address, recipient: Address, amount: UInt64): Bool {
        pre {
            amount > 0: "zero_amount"
            (self.balances[sender] ?? 0) >= amount: "insufficient_balance"
        }
        post {
            self.totalSupply == before(self.totalSupply): "supply_changed"
        }
        let senderBalance = self.balances[sender] ?? 0
        self.balances[sender] = senderBalance - amount
        self.balances[recipient] = (self.balances[recipient] ?? 0) + amount
        return true
    }
}
