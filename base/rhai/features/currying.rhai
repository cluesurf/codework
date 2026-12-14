fn multiply(a) {
    |b| a * b
}

let double = multiply(2);
print(double.call(9)); // 18
