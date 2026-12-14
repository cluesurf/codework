module Generics

&T firstOrDefault(list[&T] items, &T fallback) {
    return items == [] ? fallback : items[0];
}

tuple[int, str] demoGenerics() {
    return <firstOrDefault([10, 20], 0), firstOrDefault([], "none")>;
}
