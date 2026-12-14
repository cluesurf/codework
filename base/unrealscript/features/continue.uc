class PositiveSum extends Object;

function int SumPositives() {
    local array<int> Items;
    local int I, Total;
    Items.AddItem(3); Items.AddItem(-1); Items.AddItem(4);
    Items.AddItem(-2); Items.AddItem(5);
    for (I = 0; I < Items.Length; I++) {
        if (Items[I] < 0) {
            continue;
        }
        Total += Items[I];
    }
    return Total;
}
