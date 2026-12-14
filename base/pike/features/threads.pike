int sum_array(array(int) items) {
    int total = 0;
    foreach (items, int item) {
        total += item;
    }
    return total;
}

int threaded_sum(array(int) left, array(int) right) {
    array(int) slots = ({ 0, 0 });
    Thread.Thread first = Thread.Thread(lambda() {
        slots[0] = sum_array(left);
    });
    Thread.Thread second = Thread.Thread(lambda() {
        slots[1] = sum_array(right);
    });
    first->wait();
    second->wait();
    return slots[0] + slots[1];
}

int main() {
    write("%d\n", threaded_sum(({ 1, 2, 3 }), ({ 4, 5, 6 })));
    return 0;
}
