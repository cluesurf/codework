let nums = [3, 7, 12, 19];

let doubled = for n in nums {
    if n > 10 {
        break n * 2;
    }
};

print(doubled); // 24
