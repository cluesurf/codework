GenericArray<int> make_list (int[] items) {
    var list = new GenericArray<int> ();
    foreach (int item in items) {
        list.add (item);
    }
    return list;
}

int sum_list (GenericArray<int> items) {
    int total = 0;
    for (uint index = 0; index < items.length; index++) {
        total += items[index];
    }
    return total;
}

int threaded_sum (GenericArray<int> left, GenericArray<int> right) {
    var first = new Thread<int> ("left", () => sum_list (left));
    var second = new Thread<int> ("right", () => sum_list (right));
    int[] slots = { first.join (), second.join () };
    return slots[0] + slots[1];
}

void main () {
    var left = make_list (new int[] { 1, 2, 3 });
    var right = make_list (new int[] { 4, 5, 6 });
    print ("%d\n", threaded_sum (left, right));
}
