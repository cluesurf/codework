[T*] filterByType<T>({Anything*} items)
        => [for (item in items) if (is T item) item];

shared void run() {
    value mixed = [1, "red", 2, "blue"];
    print(filterByType<String>(mixed));
    print(filterByType<Integer>(mixed));
}
