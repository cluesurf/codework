fn main() {
    let temp = 22;
    let tier = if temp >= 30 {
        "hot"
    } else if temp >= 15 {
        "mild"
    } else {
        "cold"
    };
    print(tier); // mild
}
