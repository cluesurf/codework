class BankAccount
	def constructor owner, balance = 0
		self.owner = owner
		self.balance = balance

	def deposit amount
		self.balance += amount
		self.balance

const ada = new BankAccount("Ada", 100)
const grace = new BankAccount("Grace", 200)
ada.deposit(50)
console.log(ada.balance, grace.balance)
