module PersistentCollections

tuple[list[int], list[int]] appendImmutable() {
    list[int] base = [1, 2, 3];
    list[int] next = base + [4];
    return <base, next>;
}
