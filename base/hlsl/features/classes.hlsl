class BankAccount {
    uint ownerId;
    int balance;

    int deposit(int amount) {
        balance += amount;
        return balance;
    }
};

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    BankAccount alice;
    alice.ownerId = 1u;
    alice.balance = 100;

    BankAccount bob;
    bob.ownerId = 2u;
    bob.balance = 20;

    results[0] = alice.deposit(50);
    results[1] = bob.balance;
}
