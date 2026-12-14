function sumAll() {
    var total = 0;
    for (var i = 0; i < argument_count; i++) {
        total += argument[i];
    }
    return total;
}

var sum = sumAll(1, 2, 3, 4);
