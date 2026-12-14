void main() {
    int total = 10;
    int innerTotal = 0;
    {
        int total = 25;
        innerTotal = total;
    }
    print("inner=" + innerTotal + " outer=" + total + "\n");
}
