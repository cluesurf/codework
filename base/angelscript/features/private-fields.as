class SecretCounter {
    private int count = 0;

    int next() {
        count++;
        return count;
    }
}

void main() {
    SecretCounter counter;
    print(counter.next() + " " + counter.next() + "\n");
    // counter.count = 99; // compile-time error: private member
}
