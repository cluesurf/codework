#include "code.cpp"
#include <fstream>
#include <iomanip>
#include <iostream>
#include <string>
#include <vector>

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

    ProcessedImage result;
    if (!processImage(raw, outWidth, outHeight, result)) {
        std::cerr << "Expected binary P6 PPM with maxval 255\n";
        return 1;
    }

    std::ofstream output(outputPath, std::ios::binary);
    if (!output) {
        std::cerr << "Failed to write " << outputPath << '\n';
        return 1;
    }
    std::string pgmHeader = "P5\n" + std::to_string(result.width) + " " + std::to_string(result.height) + "\n255\n";
    output.write(pgmHeader.data(), static_cast<std::streamsize>(pgmHeader.size()));
    output.write(reinterpret_cast<const char*>(result.pixels.data()), static_cast<std::streamsize>(result.pixels.size()));
    output.close();

    std::cout << "dimensions " << result.width << 'x' << result.height
              << " min " << result.minByte
              << " max " << result.maxByte
              << " mean " << std::fixed << std::setprecision(4) << result.mean
              << " sum " << result.sum << '\n';
    return 0;
}
