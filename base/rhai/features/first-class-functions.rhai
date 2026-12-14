fn addOne(x) { x + 1 }
fn square(x) { x * x }

let ops = [Fn("addOne"), Fn("square")];
let value = 3;
for op in ops {
    value = op.call(value);
}

print(value); // 16
