class Selector(<T>) {
    T first_or_default(array(T) items, T fallback) {
        if (sizeof(items) > 0) {
            return items[0];
        }
        return fallback;
    }
}

int main() {
    Selector(<int>) int_selector = Selector(<int>)();
    Selector(<string>) string_selector = Selector(<string>)();
    int first_number = int_selector->first_or_default(({ 10, 20 }), 0);
    string first_label = string_selector->first_or_default(({}), "none");
    write("%d %s\n", first_number, first_label);
    return 0;
}
