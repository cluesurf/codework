use vstd::prelude::*;

verus! {

pub fn classify(temp: i32) -> (tier: &'static str)
    ensures
        temp >= 30 ==> tier == "hot",
        15 <= temp < 30 ==> tier == "mild",
        temp < 15 ==> tier == "cold",
{
    let tier = if temp >= 30 {
        "hot"
    } else if temp >= 15 {
        "mild"
    } else {
        "cold"
    };
    tier
}

} // verus!

fn main() {
    assert_eq!(classify(32), "hot");
    assert_eq!(classify(20), "mild");
    assert_eq!(classify(5), "cold");
}
