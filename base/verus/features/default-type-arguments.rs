use vstd::prelude::*;

verus! {

pub struct Container<T = &'static str> {
    pub value: T,
}

pub fn build_containers() -> (result: (Container, Container<i32>))
    ensures
        result.0.value == "ready",
        result.1.value == 42,
{
    let text_box: Container = Container { value: "ready" };
    let int_box: Container<i32> = Container { value: 42 };
    (text_box, int_box)
}

} // verus!

fn main() {
    let (text_box, int_box) = build_containers();
    assert_eq!(text_box.value, "ready");
    assert_eq!(int_box.value, 42);
}
