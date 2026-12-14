import taichi as ti

ti.init(arch=ti.cpu)

@ti.data_oriented
class BankAccount:
    def __init__(self, owner: str, initial: float):
        self.owner = owner
        self.balance = ti.field(dtype=ti.f32, shape=())
        self.balance[None] = initial

    @ti.kernel
    def deposit(self, amount: ti.f32) -> ti.f32:
        self.balance[None] += amount
        return self.balance[None]

ada = BankAccount("Ada", 100.0)
grace = BankAccount("Grace", 200.0)
print(ada.deposit(50.0), grace.balance[None])
