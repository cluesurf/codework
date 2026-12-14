library "code";
import Cpp inline """
#include <algorithm>
#include <cstdint>
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

struct WordFrequencyResult {
  std::vector<std::pair<std::string, uint64_t>> top;
  uint64_t total = 0;
  size_t unique = 0;
};

WordFrequencyResult CountWords(const std::vector<unsigned char>& bytes, int64_t top_n) {
  std::unordered_map<std::string, uint64_t> counts;
  uint64_t total = 0;
  std::string current;
  current.reserve(64);

  auto flush_word = [&]() {
    if (current.empty()) return;
    ++counts[current];
    ++total;
    current.clear();
  };

  for (unsigned char ch : bytes) {
    if ((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z')) {
      if (ch >= 'A' && ch <= 'Z') ch = static_cast<unsigned char>(ch + 32);
      current.push_back(static_cast<char>(ch));
    } else {
      flush_word();
    }
  }
  flush_word();

  std::vector<std::pair<std::string, uint64_t>> entries(counts.begin(), counts.end());
  std::sort(entries.begin(), entries.end(), [](const auto& a, const auto& b) {
    if (a.second != b.second) return a.second > b.second;
    return a.first < b.first;
  });

  size_t limit = static_cast<size_t>(top_n < 0 ? 0 : top_n);
  if (limit > entries.size()) limit = entries.size();
  entries.resize(limit);

  WordFrequencyResult out;
  out.top = std::move(entries);
  out.total = total;
  out.unique = counts.size();
  return out;
}
""";

fn AnalyzeWords(bytes: Cpp.std.vector(u8), top_n: i64) -> Cpp.WordFrequencyResult {
  return Cpp.CountWords(bytes, top_n);
}
