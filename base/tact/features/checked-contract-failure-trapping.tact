fun readElement(items: map<Int, Int>, index: Int): Int {
    require(index >= 0 && index < 3, "index out of bounds");
    return items.get(index)!!;
}

fun sampleRead(): Int {
    let items: map<Int, Int> = emptyMap();
    items.set(0, 10);
    items.set(1, 20);
    items.set(2, 30);
    return readElement(items, 1);
}
