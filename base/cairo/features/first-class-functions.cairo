use core::ops::Fn;

fn add_one(value: i32) -> i32 { value + 1 }
fn square(value: i32) -> i32 { value * value }

#[derive(Copy, Drop)]
enum NumericOp {
    AddOne,
    Square,
}

impl NumericOpFn of Fn<NumericOp, (i32,)> {
    type Output = i32;
    fn call(self: @NumericOp, args: (i32,)) -> i32 {
        let (value,) = args;
        match self {
            NumericOp::AddOne => add_one(value),
            NumericOp::Square => square(value),
        }
    }
}

fn apply_all(operations: Span<NumericOp>, initial: i32) -> i32 {
    let mut current = initial;
    for op in operations {
        let callable = *op;
        current = callable(current);
    };
    current
}

fn main() {
    let pipeline = array![NumericOp::AddOne, NumericOp::Square];
    assert_eq!(apply_all(pipeline.span(), 3), 16);
}
