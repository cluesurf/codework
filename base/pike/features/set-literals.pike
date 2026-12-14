int unique_tag_count() {
    multiset(string) tags = (< "red", "blue", "red", "green" >);
    return sizeof(tags);
}

int main() {
    write("%d\n", unique_tag_count());
    return 0;
}
