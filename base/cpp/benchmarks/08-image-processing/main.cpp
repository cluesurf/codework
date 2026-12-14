#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <limits>
#include <string>
#include <vector>

struct P6Header {
    size_t width = 0;
    size_t height = 0;
    size_t offset = 0;
};

static bool parseP6Header(const std::vector<unsigned char>& buffer, P6Header& out) {
    size_t index = 0;
    std::vector<std::string> tokens;
    while (tokens.size() < 4 && index < buffer.size()) {
        while (index < buffer.size() &&
               (buffer[index] == ' ' || buffer[index] == '\t' || buffer[index] == '\n' || buffer[index] == '\r')) {
            ++index;
        }
        if (index < buffer.size() && buffer[index] == '#') {
            while (index < buffer.size() && buffer[index] != '\n') ++index;
            continue;
        }
        size_t start = index;
        while (index < buffer.size() &&
               buffer[index] != ' ' && buffer[index] != '\t' &&
               buffer[index] != '\n' && buffer[index] != '\r' &&
               buffer[index] != '#') {
            ++index;
        }
        if (index > start) {
            tokens.emplace_back(
                reinterpret_cast<const char*>(buffer.data() + start),
                index - start
            );
        }
    }

    if (tokens.size() < 4 || tokens[0] != "P6" || std::strtol(tokens[3].c_str(), nullptr, 10) != 255) {
        return false;
    }
    out.width = static_cast<size_t>(std::strtoull(tokens[1].c_str(), nullptr, 10));
    out.height = static_cast<size_t>(std::strtoull(tokens[2].c_str(), nullptr, 10));
    out.offset = index + 1;
    return true;
}

static inline int clampInt(int value, int lo, int hi) {
    return value < lo ? lo : (value > hi ? hi : value);
}

int main(int argc, char** argv) {
    if (argc < 5) {
        std::cerr << "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]\n";
        return 1;
    }

    const std::string inputPath = argv[1];
    const std::string outputPath = argv[2];
    const size_t outWidth = static_cast<size_t>(std::strtoull(argv[3], nullptr, 10));
    const size_t outHeight = static_cast<size_t>(std::strtoull(argv[4], nullptr, 10));

    if (outWidth == 0 || outHeight == 0) {
        std::cerr << "Invalid output dimensions\n";
        return 1;
    }

    std::ifstream input(inputPath, std::ios::binary);
    if (!input) {
        std::cerr << "Failed to open " << inputPath << '\n';
        return 1;
    }
    std::vector<unsigned char> raw(
        (std::istreambuf_iterator<char>(input)),
        std::istreambuf_iterator<char>()
    );

    P6Header header;
    if (!parseP6Header(raw, header)) {
        std::cerr << "Expected binary P6 PPM with maxval 255\n";
        return 1;
    }

    const size_t inWidth = header.width;
    const size_t inHeight = header.height;
    std::vector<double> gray(inWidth * inHeight);
    for (size_t i = 0; i < inWidth * inHeight; ++i) {
        const size_t p = header.offset + i * 3;
        gray[i] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2];
    }

    std::vector<double> resized(outWidth * outHeight);
    for (size_t dy = 0; dy < outHeight; ++dy) {
        double sy = outHeight > 1 ? static_cast<double>(dy * (inHeight - 1)) / static_cast<double>(outHeight - 1) : 0.0;
        size_t y0 = static_cast<size_t>(std::floor(sy));
        size_t y1 = std::min(y0 + 1, inHeight - 1);
        double fy = sy - static_cast<double>(y0);
        for (size_t dx = 0; dx < outWidth; ++dx) {
            double sx = outWidth > 1 ? static_cast<double>(dx * (inWidth - 1)) / static_cast<double>(outWidth - 1) : 0.0;
            size_t x0 = static_cast<size_t>(std::floor(sx));
            size_t x1 = std::min(x0 + 1, inWidth - 1);
            double fx = sx - static_cast<double>(x0);
            resized[dy * outWidth + dx] =
                (1.0 - fx) * (1.0 - fy) * gray[y0 * inWidth + x0] +
                fx * (1.0 - fy) * gray[y0 * inWidth + x1] +
                (1.0 - fx) * fy * gray[y1 * inWidth + x0] +
                fx * fy * gray[y1 * inWidth + x1];
        }
    }

    static constexpr double weights[5] = {1.0, 4.0, 6.0, 4.0, 1.0};
    std::vector<double> blurred(outWidth * outHeight);
    const int outWInt = static_cast<int>(outWidth);
    const int outHInt = static_cast<int>(outHeight);

    for (int y = 0; y < outHInt; ++y) {
        for (int x = 0; x < outWInt; ++x) {
            double acc = 0.0;
            for (int ky = -2; ky <= 2; ++ky) {
                int sy = clampInt(y + ky, 0, outHInt - 1);
                double wy = weights[ky + 2];
                for (int kx = -2; kx <= 2; ++kx) {
                    int sx = clampInt(x + kx, 0, outWInt - 1);
                    acc += resized[static_cast<size_t>(sy) * outWidth + static_cast<size_t>(sx)] * wy * weights[kx + 2];
                }
            }
            blurred[static_cast<size_t>(y) * outWidth + static_cast<size_t>(x)] = acc / 256.0;
        }
    }

    std::vector<double> edges(outWidth * outHeight);
    double minValue = std::numeric_limits<double>::infinity();
    double maxValue = -std::numeric_limits<double>::infinity();

    for (int y = 0; y < outHInt; ++y) {
        size_t ym1 = static_cast<size_t>(clampInt(y - 1, 0, outHInt - 1));
        size_t yp1 = static_cast<size_t>(clampInt(y + 1, 0, outHInt - 1));
        size_t yc = static_cast<size_t>(y);
        for (int x = 0; x < outWInt; ++x) {
            size_t xm1 = static_cast<size_t>(clampInt(x - 1, 0, outWInt - 1));
            size_t xp1 = static_cast<size_t>(clampInt(x + 1, 0, outWInt - 1));
            size_t xc = static_cast<size_t>(x);
            double gx =
                -blurred[ym1 * outWidth + xm1] + blurred[ym1 * outWidth + xp1] -
                2.0 * blurred[yc * outWidth + xm1] + 2.0 * blurred[yc * outWidth + xp1] -
                blurred[yp1 * outWidth + xm1] + blurred[yp1 * outWidth + xp1];
            double gy =
                -blurred[ym1 * outWidth + xm1] - 2.0 * blurred[ym1 * outWidth + xc] - blurred[ym1 * outWidth + xp1] +
                blurred[yp1 * outWidth + xm1] + 2.0 * blurred[yp1 * outWidth + xc] + blurred[yp1 * outWidth + xp1];
            double mag = std::hypot(gx, gy);
            edges[yc * outWidth + xc] = mag;
            if (mag < minValue) minValue = mag;
            if (mag > maxValue) maxValue = mag;
        }
    }

    const size_t pixelCount = outWidth * outHeight;
    std::vector<unsigned char> pixels(pixelCount, 0);
    const double span = maxValue - minValue;
    int minByte = 255;
    int maxByte = 0;
    uint64_t sum = 0;

    for (size_t i = 0; i < pixelCount; ++i) {
        int val = span < 1e-12
            ? 0
            : clampInt(static_cast<int>(std::floor(((edges[i] - minValue) * 255.0) / span + 0.5)), 0, 255);
        pixels[i] = static_cast<unsigned char>(val);
        if (val < minByte) minByte = val;
        if (val > maxByte) maxByte = val;
        sum += static_cast<uint64_t>(val);
    }

    std::ofstream output(outputPath, std::ios::binary);
    if (!output) {
        std::cerr << "Failed to write " << outputPath << '\n';
        return 1;
    }
    std::string pgmHeader = "P5\n" + std::to_string(outWidth) + " " + std::to_string(outHeight) + "\n255\n";
    output.write(pgmHeader.data(), static_cast<std::streamsize>(pgmHeader.size()));
    output.write(reinterpret_cast<const char*>(pixels.data()), static_cast<std::streamsize>(pixels.size()));
    output.close();

    double mean = static_cast<double>(sum) / static_cast<double>(pixelCount);
    std::cout << "dimensions " << outWidth << 'x' << outHeight
              << " min " << minByte
              << " max " << maxByte
              << " mean " << std::fixed << std::setprecision(4) << mean
              << " sum " << sum << '\n';
    return 0;
}
