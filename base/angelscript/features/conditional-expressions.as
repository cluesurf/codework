string classifyTemp(int temp) {
    const string tier = temp >= 30 ? "hot" : (temp >= 15 ? "mild" : "cold");
    return tier;
}

void main() {
    print(classifyTemp(34) + " " + classifyTemp(20) + " " + classifyTemp(5) + "\n");
}
