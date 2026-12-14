struct Pair {
    inner: i32,
    outer: i32,
}

fn scopedTotals() -> Pair {
    let total = 10;
    var innerTotal = 0;
    {
        let total = 25;
        innerTotal = total;
    }
    return Pair { innerTotal, total };
}

fn main() {
    let res = scopedTotals();
    print(res.inner, " ", res.outer); // 25 10
}
