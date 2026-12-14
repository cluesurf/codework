# cython: language_level=3

cdef class BankAccount:
    cdef public str owner
    cdef public long balance

    def __cinit__(self, str owner, long balance):
        self.owner = owner
        self.balance = balance

    cpdef long deposit(self, long amount):
        self.balance += amount
        return self.balance


alice = BankAccount("Alice", 100)
bob = BankAccount("Bob", 20)
print(alice.deposit(50))
print(bob.balance)
