#include <iostream>
#include <string>

std::string concat(const std::string& first, const std::string& second) {
    return first + second;
}

int main() {
    std::string first = "Ada";
    std::string last = "Lovelace";
    std::string full_name = first + " " + last;
    std::cout << full_name << '\n';
    std::cout << concat("v", "2") << '\n';
}
