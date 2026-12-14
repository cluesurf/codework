string startup_status() {
    return "ready";
}

int main(int argc, array(string) argv) {
    write("%s\n", startup_status());
    return 0;
}
