#include <iostream>
#include <string>

int main() {
    std::string value = "42";
    int parsed = std::stoi(value);
    {
        int value = parsed;
        int doubled = value * 2;
        {
            int value = doubled;
            std::cout << value << '\n';
        }
    }
}
