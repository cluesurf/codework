#include <iostream>
#include <string>

struct Value {
    virtual ~Value() = default;
};

struct StringValue : Value {
    std::string text;
    explicit StringValue(std::string input) : text(std::move(input)) {}
};

struct IntValue : Value {
    int number;
    explicit IntValue(int input) : number(input) {}
};

int stringLengthOrMinusOne(const Value& value) {
    if (const auto* textValue = dynamic_cast<const StringValue*>(&value)) {
        return static_cast<int>(textValue->text.size());
    }
    return -1;
}

int main() {
    std::cout << stringLengthOrMinusOne(StringValue{"hello"}) << ' '
              << stringLengthOrMinusOne(IntValue{42}) << '\n';
}
