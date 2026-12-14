class SecretCounter {
    private int count = 0;

    int next() {
        count += 1;
        return count;
    }
}

int main() {
    SecretCounter counter = SecretCounter();
    write("%d %d exposed=%d\n",
          counter->next(),
          counter->next(),
          has_index(counter, "count"));
    return 0;
}
