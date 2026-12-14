Integer clamp(Integer number, Integer low, Integer high) {
    if (number < low) {
        return low;
    } else if (number > high) {
        return high;
    } else {
        return number;
    }
}

shared void run() {
    print(clamp(15, 0, 10));
    print(clamp(-3, 0, 10));
    print(clamp(7, 0, 10));
}
