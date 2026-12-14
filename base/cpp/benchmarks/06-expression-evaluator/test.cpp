#include "code.cpp"
#include <cctype>
#include <cmath>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <string>
#include <utility>
#include <vector>

static std::string trim(const std::string& input) {
    size_t start = 0;
    while (start < input.size() && std::isspace(static_cast<unsigned char>(input[start]))) ++start;
    size_t end = input.size();
    while (end > start && std::isspace(static_cast<unsigned char>(input[end - 1]))) --end;
    return input.substr(start, end - start);
}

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

    std::cout << std::fixed << std::setprecision(6);
    std::string raw;
    while (std::getline(input, raw)) {
        std::string line = trim(raw);
        if (line.empty() || line[0] == '#') continue;
        try {
            auto expr = parseLine(line);
            std::vector<std::pair<std::string, double>> env;
            double value = evaluate(*expr, env);
            double normalized = std::fabs(value) < 1e-12 ? 0.0 : value;
            std::cout << "ok " << normalized << '\n';
        } catch (const EvalFailure& err) {
            std::cout << "error " << err.code << '\n';
        } catch (...) {
            std::cout << "error syntax_error\n";
        }
    }
    return 0;
}
