// Read-only stream view over owned storage before appending
import ceylon.collection { ArrayList }

Integer sumSlice({Integer*} view) {
    variable Integer total = 0;
    for (value item in view) {
        total += item;
    }
    return total;
}

shared void run() {
    value items = ArrayList<Integer> { 2, 4, 6 };
    Integer total = sumSlice(items);
    items.add(8);
    print("sum=``total`` len=``items.size``");
}
