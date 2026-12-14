string classify(int temperature) {
    string tier = temperature >= 30 ? "hot" : (temperature >= 15 ? "mild" : "cold");
    return tier;
}

int main() {
    write("%s %s %s\n", classify(32), classify(20), classify(5));
    return 0;
}
