int addTenLocally(int amount) {
    amount = amount + 10;
    return amount;
}

RWStructuredBuffer<int> results : register(u0);

[numthreads(1, 1, 1)]
void main(uint3 id : SV_DispatchThreadID) {
    int price = 50;
    int adjusted = addTenLocally(price);
    results[0] = adjusted;
    results[1] = price;
}
