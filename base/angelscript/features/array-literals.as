void main() {
    array<int> primes = { 2, 3, 5, 7, 11 };
    uint count = primes.length();
    int first = primes[0];
    int last = primes[count - 1];
    print(count + " " + first + " " + last + "\n");
}
