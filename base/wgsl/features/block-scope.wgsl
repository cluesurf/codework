fn scopedTotals() -> vec2<i32> {
    let total: i32 = 10;
    var innerTotal: i32 = 0;
    {
        let total: i32 = 25;
        innerTotal = total;
    }
    return vec2<i32>(innerTotal, total);
}
