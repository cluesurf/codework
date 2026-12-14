T firstOrDefault<T>({T*} items, T fallback)
        given T satisfies Object
        => items.first else fallback;

shared void run() {
    print(firstOrDefault([10, 20], 0));
    print(firstOrDefault<String>([], "none"));
}
