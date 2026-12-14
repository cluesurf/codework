fn shadowInBlock() {
    let total = 10;
    let innerTotal = 0;
    {
        let total = 25;
        innerTotal = total;
    }
    [innerTotal, total]
}

print(shadowInBlock()); // [25, 10]
