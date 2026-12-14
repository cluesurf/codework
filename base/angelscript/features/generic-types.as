// AngelScript provides host-registered generic template types such as array<T>
int firstOrDefault(const array<int> &in items, int fallback) {
    return items.length() > 0 ? items[0] : fallback;
}

string firstOrDefault(const array<string> &in items, const string &in fallback) {
    return items.length() > 0 ? items[0] : fallback;
}

void main() {
    array<int> nums = { 10, 20 };
    array<string> emptyNames;
    print(firstOrDefault(nums, 0) + " " + firstOrDefault(emptyNames, "none") + "\n");
}
