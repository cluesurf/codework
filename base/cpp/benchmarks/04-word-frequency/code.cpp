#include <algorithm>
#include <cstdint>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

struct FrequencyReport {
    std::vector<std::pair<std::string, uint64_t>> entries;
    uint64_t total = 0;
    size_t unique = 0;
};

static FrequencyReport countWords(const std::vector<unsigned char>& bytes) {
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

    FrequencyReport report;
    report.unique = counts.size();
    report.total = total;
    report.entries = std::move(entries);
    return report;
}
