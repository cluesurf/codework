String classify(Integer temperature) {
    String tier =
        if (temperature >= 30) then "hot"
        else if (temperature >= 15) then "mild"
        else "cold";
    return tier;
}

shared void run() {
    print(classify(32));
    print(classify(20));
    print(classify(5));
}
