fn applyTwice(func, value) {
    func.call(func.call(value))
}

let result = applyTwice(|x| x + 3, 4);
print(result); // 10
