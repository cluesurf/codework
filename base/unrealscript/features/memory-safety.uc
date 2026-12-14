class SafeBufferOps extends Object;

function int SumReadOnly(const out array<int> Values) {
    local int I, Total;
    for (I = 0; I < Values.Length; I++) {
        Total += Values[I];
    }
    return Total;
}

function int BorrowThenMutate() {
    local array<int> Owned;
    local int InitialSum;
    Owned.AddItem(10); Owned.AddItem(20);
    InitialSum = SumReadOnly(Owned);
    Owned.AddItem(30);
    return InitialSum + Owned[2];
}
