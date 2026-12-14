#include <algorithm>
#include <cmath>
#include <cstdint>
#include <cstdlib>
#include <limits>
#include <string>
#include <thread>
#include <vector>

struct P6Header {
    size_t width = 0;
    size_t height = 0;
    size_t offset = 0;
};

struct ProcessedImage {
    std::vector<unsigned char> pixels;
    size_t width = 0;
    size_t height = 0;
    int minByte = 255;
    int maxByte = 0;
    double mean = 0.0;
    uint64_t sum = 0;
};

static bool parsePositiveSize(const std::string& token, size_t& out) {
    if (token.empty() || token[0] == '-') {
        return false;
    }
    char* end = nullptr;
    unsigned long long value = std::strtoull(token.c_str(), &end, 10);
    if (end == token.c_str() || *end != '\0' || value == 0) {
        return false;
    }
    out = static_cast<size_t>(value);
    return true;
}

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

    size_t width = 0;
    size_t height = 0;
    size_t maxval = 0;
    if (tokens.size() < 4 || tokens[0] != "P6" ||
        !parsePositiveSize(tokens[1], width) ||
        !parsePositiveSize(tokens[2], height) ||
        !parsePositiveSize(tokens[3], maxval) ||
        maxval != 255) {
        return false;
    }
    if (index >= buffer.size()) {
        return false;
    }
    out.width = width;
    out.height = height;
    out.offset = index + 1;
    return true;
}

static inline int clampInt(int value, int lo, int hi) {
    return value < lo ? lo : (value > hi ? hi : value);
}

template <typename Fn>
static void runRowStripes(size_t totalRows, size_t threadCount, Fn&& fn) {
    if (threadCount <= 1) {
        fn(0, totalRows, 0);
        return;
    }
    const size_t rowsPerWorker = (totalRows + threadCount - 1) / threadCount;
    std::vector<std::thread> threads;
    threads.reserve(threadCount);
    for (size_t worker = 0; worker < threadCount; ++worker) {
        const size_t yStart = worker * rowsPerWorker;
        if (yStart >= totalRows) break;
        const size_t yEnd = std::min(totalRows, yStart + rowsPerWorker);
        threads.emplace_back([&, yStart, yEnd, worker]() {
            fn(yStart, yEnd, worker);
        });
    }
    for (auto& thread : threads) {
        thread.join();
    }
}

static bool processImage(
    const std::vector<unsigned char>& raw,
    size_t outWidth,
    size_t outHeight,
    size_t workers,
    ProcessedImage& result
) {
    if (outWidth == 0 || outHeight == 0) {
        return false;
    }
    if (outWidth > std::numeric_limits<size_t>::max() / outHeight) {
        return false;
    }

    P6Header header;
    if (!parseP6Header(raw, header)) {
        return false;
    }

    const size_t inWidth = header.width;
    const size_t inHeight = header.height;
    if (inWidth == 0 || inHeight == 0) {
        return false;
    }
    if (inWidth > std::numeric_limits<size_t>::max() / inHeight) {
        return false;
    }
    const size_t inCount = inWidth * inHeight;
    if (header.offset > raw.size() || inCount > (raw.size() - header.offset) / 3) {
        return false;
    }

    std::vector<double> gray(inCount);
    for (size_t i = 0; i < inCount; ++i) {
        const size_t p = header.offset + i * 3;
        gray[i] = 0.299 * raw[p] + 0.587 * raw[p + 1] + 0.114 * raw[p + 2];
    }

    const size_t pixelCount = outWidth * outHeight;
    const size_t threadCount = std::max<size_t>(1, std::min(workers, outHeight));

    std::vector<double> resized(pixelCount);
    runRowStripes(outHeight, threadCount, [&](size_t yStart, size_t yEnd, size_t) {
        for (size_t dy = yStart; dy < yEnd; ++dy) {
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
    });

    static constexpr double weights[5] = {1.0, 4.0, 6.0, 4.0, 1.0};
    std::vector<double> blurred(pixelCount);
    const int outWInt = static_cast<int>(outWidth);
    const int outHInt = static_cast<int>(outHeight);

    runRowStripes(outHeight, threadCount, [&](size_t yStart, size_t yEnd, size_t) {
        for (size_t yIdx = yStart; yIdx < yEnd; ++yIdx) {
            const int y = static_cast<int>(yIdx);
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
                blurred[yIdx * outWidth + static_cast<size_t>(x)] = acc / 256.0;
            }
        }
    });

    std::vector<double> edges(pixelCount);
    std::vector<double> localMins(threadCount, std::numeric_limits<double>::infinity());
    std::vector<double> localMaxs(threadCount, -std::numeric_limits<double>::infinity());

    runRowStripes(outHeight, threadCount, [&](size_t yStart, size_t yEnd, size_t worker) {
        double localMin = std::numeric_limits<double>::infinity();
        double localMax = -std::numeric_limits<double>::infinity();
        for (size_t yIdx = yStart; yIdx < yEnd; ++yIdx) {
            const int y = static_cast<int>(yIdx);
            size_t ym1 = static_cast<size_t>(clampInt(y - 1, 0, outHInt - 1));
            size_t yp1 = static_cast<size_t>(clampInt(y + 1, 0, outHInt - 1));
            size_t yc = yIdx;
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
                if (mag < localMin) localMin = mag;
                if (mag > localMax) localMax = mag;
            }
        }
        localMins[worker] = localMin;
        localMaxs[worker] = localMax;
    });

    double minValue = std::numeric_limits<double>::infinity();
    double maxValue = -std::numeric_limits<double>::infinity();
    for (size_t worker = 0; worker < threadCount; ++worker) {
        if (localMins[worker] < minValue) minValue = localMins[worker];
        if (localMaxs[worker] > maxValue) maxValue = localMaxs[worker];
    }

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

    result.pixels = std::move(pixels);
    result.width = outWidth;
    result.height = outHeight;
    result.minByte = minByte;
    result.maxByte = maxByte;
    result.mean = static_cast<double>(sum) / static_cast<double>(pixelCount);
    result.sum = sum;
    return true;
}
