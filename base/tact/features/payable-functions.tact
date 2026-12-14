contract Vault {
    balance: Int as coins = 0;

    receive("deposit") {
        self.balance += context().value;
    }

    receive("ping") {
        require(context().value == 0, "non-payable");
        self.reply("1".asComment());
    }
}
