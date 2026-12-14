#include <algorithm>
#include <cstdint>
#include <cstdlib>
#include <fstream>
#include <iostream>
#include <string>
#include <unordered_map>
#include <utility>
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

    std::vector<unsigned char> bytes(
        (std::istreambuf_iterator<char>(input)),
        std::istreambuf_iterator<char>()
    );

    std::unordered_map<std::string, uint64_t> counts;
    uint64_t total = 0;
    std::string current;
    current.reserve(64);

    auto flushWord = [&]() {
        if (current.empty()) return;
        ++counts[current];
        ++total;
        current.clear();
    };

    for (unsigned char ch : bytes) {
        if ((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z')) {
            if (ch >= 'A' && ch <= 'Z') {
                ch = static_cast<unsigned char>(ch + 32);
            }
            current.push_back(static_cast<char>(ch));
        } else {
            flushWord();
        }
    }
    flushWord();

    std::vector<std::pair<std::string, uint64_t>> entries;
    entries.reserve(counts.size());
    for (const auto& entry : counts) {
        entries.push_back(entry);
    }

    std::sort(entries.begin(), entries.end(), [](const auto& left, const auto& right) {
        if (left.second != right.second) return left.second > right.second;
        return left.first < right.first;
    });

    size_t limit = std::min(topN, entries.size());
    for (size_t i = 0; i < limit; ++i) {
        std::cout << entries[i].first << ' ' << entries[i].second << '\n';
    }
    std::cout << "total " << total << " unique " << counts.size() << '\n';
    return 0;
}
