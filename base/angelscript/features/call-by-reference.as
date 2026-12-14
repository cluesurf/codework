void swapValues(int &inout left, int &inout right) {
    int saved = left;
    left = right;
    right = saved;
}

void main() {
    int alpha = 10;
    int beta = 25;
    swapValues(alpha, beta);
    print("alpha=" + alpha + " beta=" + beta + "\n");
}
