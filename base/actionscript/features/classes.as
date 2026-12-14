package demo {
    public class BankAccount {
        public var owner:String;
        public var balance:int;

        public function BankAccount(owner:String, balance:int) {
            this.owner = owner;
            this.balance = balance;
        }

        public function deposit(amount:int):int {
            balance += amount;
            return balance;
        }
    }
}
