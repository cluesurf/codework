local numbers = [10, 20, 30, 40];
local view = numbers.slice(1, 3);
local total = 0;
foreach (n in view) {
    total += n;
}
view = null;
numbers.append(50);
print(total + " len=" + numbers.len() + "\n");
