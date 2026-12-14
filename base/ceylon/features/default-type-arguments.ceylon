class Container<T = String>(shared T item) {}

shared void run() {
    Container ready = Container("ready");
    Container<Integer> numbered = Container<Integer>(42);
    print(ready.item);
    print(numbered.item);
}
