array(int) inspect_primes() {
    array(int) primes = ({ 2, 3, 5, 7, 11 });
    return ({ sizeof(primes), primes[0], primes[-1] });
}

int main() {
    array(int) summary = inspect_primes();
    write("(%d, %d, %d)\n", summary[0], summary[1], summary[2]);
    return 0;
}
