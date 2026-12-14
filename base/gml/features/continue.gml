var items = [3, -1, 4, -2, 5];
var total = 0;
for (var i = 0; i < array_length(items); i++) {
    if (items[i] < 0) {
        continue;
    }
    total += items[i];
}
