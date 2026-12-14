#[kani::proof]
fn verify_unicode_escapes() {
    let badge = "\u{03BB} \u{1F680}";
    let mut scalars = badge.chars();

    assert_eq!(badge, "λ 🚀");
    assert_eq!(scalars.next(), Some('\u{03BB}'));
    assert_eq!(scalars.next(), Some(' '));
    assert_eq!(scalars.next(), Some('\u{1F680}'));
    assert_eq!(scalars.next(), None);
}
