class SearchUtil extends Object;

function int FirstEven(array<int> Nums) {
    local int I;
    for (I = 0; I < Nums.Length; I++) {
        if (Nums[I] % 2 == 0) {
            return Nums[I];
        }
    }
    return -1;
}
