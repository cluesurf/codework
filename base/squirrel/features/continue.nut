local items = [3, -1, 4, -2, 5];
local total = 0;
foreach (n in items) {
    if (n < 0) {
        continue;
    }
    total += n;
}
print(total + "\n");
