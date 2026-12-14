array(string) record_sign(int number, array(string) entries) {
    if (number > 0) {
        entries += ({ "pos" });
    } else if (number == 0) {
        entries += ({ "zero" });
    } else {
        entries += ({ "neg" });
    }
    return entries;
}

int main() {
    write("%O %O %O\n",
          record_sign(4, ({})),
          record_sign(0, ({})),
          record_sign(-9, ({})));
    return 0;
}
