#include <cstddef>
#include <vector>

struct MatrixSummary {
    size_t size = 0;
    double trace = 0.0;
    double sum = 0.0;
    double corners[3] = {0.0, 0.0, 0.0};
};

static MatrixSummary multiplyMatrices(
    size_t size,
    const std::vector<double>& left,
    const std::vector<double>& right
) {
    const size_t count = size * size;
    std::vector<double> product(count, 0.0);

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

    MatrixSummary summary;
    summary.size = size;
    summary.trace = trace;
    summary.sum = sum;
    summary.corners[0] = product[0];
    summary.corners[1] = product[mid * size + mid];
    summary.corners[2] = product[count - 1];
    return summary;
}
