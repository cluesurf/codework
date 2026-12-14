#include "code.cpp"
#include <algorithm>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <vector>

int main(int argc, char** argv) {
    if (argc < 2) {
        std::cerr << "Usage: program <input_file> [top_n]\n";
        return 1;
    }

    const std::string filePath = argv[1];
    size_t topN = argc > 2 ? static_cast<size_t>(std::max(0L, std::strtol(argv[2], nullptr, 10))) : 10;

    std::ifstream input(filePath, std::ios::binary);
    if (!input) {
        std::cerr << "Failed to open " << filePath << '\n';
        return 1;
    }

    input.seekg(0, std::ios::end);
    const std::streampos endPos = input.tellg();
    if (endPos < 0) {
        std::cerr << "Failed to read " << filePath << '\n';
        return 1;
    }
    const size_t fileSize = static_cast<size_t>(endPos);
    input.seekg(0, std::ios::beg);
    std::vector<unsigned char> bytes;
    bytes.resize(fileSize);
    if (fileSize > 0 && !input.read(reinterpret_cast<char*>(bytes.data()), static_cast<std::streamsize>(fileSize))) {
        std::cerr << "Failed to read " << filePath << '\n';
        return 1;
    }

    FrequencyReport report = countWords(bytes);

    size_t limit = std::min(topN, report.entries.size());
    for (size_t i = 0; i < limit; ++i) {
        std::cout << report.entries[i].first << ' ' << report.entries[i].second << '\n';
    }
    std::cout << "total " << report.total << " unique " << report.unique << '\n';
    return 0;
}
