#include <iostream>

class SecretCounter {
private:
    int count = 0;

public:
    int next() {
        ++count;
        return count;
    }
};

int main() {
    SecretCounter counter;
    // int leaked = counter.count; // compile error: 'count' is a private member of SecretCounter
    std::cout << counter.next() << ' ' << counter.next() << '\n';
}
