fn sumDoubled() -> i32 {
    let values = array(1, 2, 3);
    var total = 0;
    for (var i = 0; i < 3; i = i + 1) {
        let doubled = values[i] * 2;
        total = total + doubled;
    }
    return total;
}
