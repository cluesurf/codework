#include <cstdio>
#include <string>

struct Meters {
    int value;
    __host__ __device__ Meters(int meters) : value(meters) {}
};

std::string walkDistance(Meters distance) {
    return std::to_string(distance.value) + "m";
}

int main() {
    std::printf("%s %s\n", walkDistance(5).c_str(), walkDistance(Meters{12}).c_str());
}
