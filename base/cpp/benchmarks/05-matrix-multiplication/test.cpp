#include "code.cpp"
#include <cstddef>
#include <fstream>
#include <iomanip>
#include <iostream>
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

    for (size_t i = 0; i < count; ++i) input >> left[i];
    for (size_t i = 0; i < count; ++i) input >> right[i];

    MatrixSummary summary = multiplyMatrices(size, left, right);

    std::cout << "size " << summary.size << '\n'
              << std::fixed << std::setprecision(6)
              << "trace " << summary.trace << '\n'
              << "sum " << summary.sum << '\n'
              << "corners " << summary.corners[0] << ' ' << summary.corners[1] << ' ' << summary.corners[2] << '\n';
    return 0;
}
