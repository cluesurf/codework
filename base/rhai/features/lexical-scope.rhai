let base = 10;
let addBase = |x| x + base;

fn callWithLocalBase(adder) {
    let base = 100;
    adder.call(5)
}

print(callWithLocalBase(addBase)); // 15
