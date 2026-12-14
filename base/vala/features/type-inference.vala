int sum_doubled () {
    var numbers = new int[] { 1, 2, 3 };
    var total = 0;
    foreach (var item in numbers) {
        var doubled = item * 2;
        total += doubled;
    }
    return total;
}

void main () {
    print ("%d\n", sum_doubled ());
}
