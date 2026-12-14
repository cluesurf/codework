let items = [3, -1, 4, -2, 5];
let sum = 0;

for item in items {
    if item < 0 {
        continue;
    }
    sum += item;
}

print(sum); // 12
