use vstd::prelude::*;

verus! {

pub fn badge_text() -> (badge: &'static str)
    ensures
        badge@.len() == 3,
{
    let badge = "\u{03BB} \u{1F680}";
    badge
}

} // verus!

fn main() {
    let badge = badge_text();
    let scalars: Vec<u32> = badge.chars().map(|ch| ch as u32).collect();
    assert_eq!(badge, "λ 🚀");
    assert_eq!(scalars, vec![0x03BB, 0x0020, 0x1F680]);
}
