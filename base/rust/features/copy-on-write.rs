use std::borrow::Cow;

fn main() {
    let original = vec![10, 20, 30];
    let mut copy: Cow<'_, [i32]> = Cow::Borrowed(&original);
    assert_eq!(original.as_ptr(), copy.as_ptr());

    copy.to_mut()[0] = 99;
    assert_ne!(original.as_ptr(), copy.as_ptr());
    assert_eq!(original, [10, 20, 30]);
    assert_eq!(copy.as_ref(), &[99, 20, 30]);
    println!("original={original:?} copy={copy:?}");
}
