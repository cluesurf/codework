#include <iostream>

struct Scaler {
    virtual ~Scaler() = default;
    virtual int scale(int value) const { return value; }
};

struct DoubleScaler final : Scaler {
    int scale(int value) const override {
        int override = value;
        int final = override * 2;
        return final;
    }
};

int contextualDemo(int value) {
    DoubleScaler scaler;
    return scaler.scale(value);
}

int main() {
    std::cout << contextualDemo(5) << '\n';
}
