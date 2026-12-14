#include <cstddef>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <string>
#include <vector>

int main(int argc, char** argv) {
    if (argc < 2) {
        std::cerr << "Usage: program <input_file>\n";
        return 1;
    }

    std::ifstream input(argv[1]);
    if (!input) {
        std::cerr << "Failed to open " << argv[1] << '\n';
        return 1;
    }

    size_t size = 0;
    if (!(input >> size)) {
        std::cerr << "Failed to read matrix size\n";
        return 1;
    }

    const size_t count = size * size;
    std::vector<double> left(count);
    std::vector<double> right(count);
    std::vector<double> product(count, 0.0);

    for (size_t i = 0; i < count; ++i) input >> left[i];
    for (size_t i = 0; i < count; ++i) input >> right[i];

    for (size_t row = 0; row < size; ++row) {
        const size_t rowOffset = row * size;
        for (size_t inner = 0; inner < size; ++inner) {
            const double scale = left[rowOffset + inner];
            const size_t rightOffset = inner * size;
            for (size_t col = 0; col < size; ++col) {
                product[rowOffset + col] += scale * right[rightOffset + col];
            }
        }
    }

    double trace = 0.0;
    double sum = 0.0;
    for (size_t i = 0; i < size; ++i) trace += product[i * size + i];
    for (size_t i = 0; i < count; ++i) sum += product[i];
    const size_t mid = size / 2;

    std::cout << "size " << size << '\n'
              << std::fixed << std::setprecision(6)
              << "trace " << trace << '\n'
              << "sum " << sum << '\n'
              << "corners " << product[0] << ' ' << product[mid * size + mid] << ' ' << product[count - 1] << '\n';
    return 0;
}
