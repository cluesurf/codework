local values = [10, 20, 30, 40, 50];
local middle = values.slice(1, 4);
local total = 0;
foreach (v in middle) {
    total += v;
}
print(total + "\n");
