#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <iostream>
#include <memory>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

struct EvalFailure : std::runtime_error {
    std::string code;
    explicit EvalFailure(std::string c) : std::runtime_error(c), code(std::move(c)) {}
};

enum class ExprKind { Number, Variable, Negate, Binary, Let, Call };

struct Expression {
    ExprKind kind;
    double numberValue = 0.0;
    char binaryOp = 0;
    std::string name;
    std::unique_ptr<Expression> first;
    std::unique_ptr<Expression> second;
    std::vector<std::unique_ptr<Expression>> args;
};

static std::vector<std::string> tokenize(const std::string& source) {
    std::vector<std::string> tokens;
    size_t i = 0;
    while (i < source.size()) {
        unsigned char ch = static_cast<unsigned char>(source[i]);
        if (std::isspace(ch)) {
            ++i;
            continue;
        }
        if (ch == '(' || ch == ')') {
            tokens.emplace_back(1, static_cast<char>(ch));
            ++i;
            continue;
        }
        size_t start = i;
        while (i < source.size()) {
            unsigned char c = static_cast<unsigned char>(source[i]);
            if (std::isspace(c) || c == '(' || c == ')') break;
            ++i;
        }
        tokens.push_back(source.substr(start, i - start));
    }
    return tokens;
}

static bool isIdentifier(const std::string& token) {
    if (token.empty()) return false;
    unsigned char first = static_cast<unsigned char>(token[0]);
    if (!(std::isalpha(first) || first == '_')) return false;
    for (size_t i = 1; i < token.size(); ++i) {
        unsigned char c = static_cast<unsigned char>(token[i]);
        if (!(std::isalnum(c) || c == '_')) return false;
    }
    return true;
}

static bool isNumberLiteral(const std::string& token) {
    if (token.empty()) return false;
    size_t i = 0;
    if (token[i] == '-') {
        ++i;
        if (i == token.size()) return false;
    }
    size_t intDigits = 0;
    while (i < token.size() && std::isdigit(static_cast<unsigned char>(token[i]))) {
        ++i;
        ++intDigits;
    }
    if (intDigits == 0) return false;
    if (i == token.size()) return true;
    if (token[i] != '.') return false;
    ++i;
    size_t fracDigits = 0;
    while (i < token.size() && std::isdigit(static_cast<unsigned char>(token[i]))) {
        ++i;
        ++fracDigits;
    }
    return fracDigits > 0 && i == token.size();
}

struct Parser {
    const std::vector<std::string>& tokens;
    size_t position = 0;

    std::unique_ptr<Expression> parseExpression() {
        if (position >= tokens.size()) throw EvalFailure("syntax_error");
        const std::string& token = tokens[position++];
        if (token == ")") throw EvalFailure("syntax_error");
        if (token != "(") {
            if (isNumberLiteral(token)) {
                auto expr = std::make_unique<Expression>();
                expr->kind = ExprKind::Number;
                expr->numberValue = std::strtod(token.c_str(), nullptr);
                return expr;
            }
            if (isIdentifier(token)) {
                auto expr = std::make_unique<Expression>();
                expr->kind = ExprKind::Variable;
                expr->name = token;
                return expr;
            }
            throw EvalFailure("syntax_error");
        }

        if (position >= tokens.size() || tokens[position] == ")") {
            throw EvalFailure("syntax_error");
        }
        const std::string& head = tokens[position++];

        if (head == "let") {
            if (position >= tokens.size()) throw EvalFailure("syntax_error");
            const std::string& name = tokens[position++];
            if (!isIdentifier(name)) throw EvalFailure("syntax_error");
            auto value = parseExpression();
            auto body = parseExpression();
            if (position >= tokens.size() || tokens[position++] != ")") {
                throw EvalFailure("syntax_error");
            }
            auto expr = std::make_unique<Expression>();
            expr->kind = ExprKind::Let;
            expr->name = name;
            expr->first = std::move(value);
            expr->second = std::move(body);
            return expr;
        }

        if (head == "call") {
            if (position >= tokens.size()) throw EvalFailure("syntax_error");
            const std::string& name = tokens[position++];
            if (!isIdentifier(name)) throw EvalFailure("syntax_error");
            auto expr = std::make_unique<Expression>();
            expr->kind = ExprKind::Call;
            expr->name = name;
            while (position < tokens.size() && tokens[position] != ")") {
                expr->args.push_back(parseExpression());
            }
            if (position >= tokens.size() || tokens[position++] != ")") {
                throw EvalFailure("syntax_error");
            }
            return expr;
        }

        if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
            std::vector<std::unique_ptr<Expression>> args;
            while (position < tokens.size() && tokens[position] != ")") {
                args.push_back(parseExpression());
            }
            if (position >= tokens.size() || tokens[position++] != ")") {
                throw EvalFailure("syntax_error");
            }
            if (head == "neg") {
                if (args.size() != 1) throw EvalFailure("arity_mismatch");
                auto expr = std::make_unique<Expression>();
                expr->kind = ExprKind::Negate;
                expr->first = std::move(args[0]);
                return expr;
            }
            if (args.size() != 2) throw EvalFailure("arity_mismatch");
            auto expr = std::make_unique<Expression>();
            expr->kind = ExprKind::Binary;
            expr->binaryOp = head[0];
            expr->first = std::move(args[0]);
            expr->second = std::move(args[1]);
            return expr;
        }

        throw EvalFailure("syntax_error");
    }
};

static std::unique_ptr<Expression> parseLine(const std::string& line) {
    auto tokens = tokenize(line);
    Parser parser{tokens, 0};
    auto expr = parser.parseExpression();
    if (parser.position != tokens.size()) throw EvalFailure("syntax_error");
    return expr;
}

static double evaluate(const Expression& expr, const std::unordered_map<std::string, double>& env) {
    switch (expr.kind) {
        case ExprKind::Number:
            return expr.numberValue;
        case ExprKind::Variable: {
            auto it = env.find(expr.name);
            if (it == env.end()) throw EvalFailure("unbound_variable");
            return it->second;
        }
        case ExprKind::Negate:
            return -evaluate(*expr.first, env);
        case ExprKind::Binary: {
            double left = evaluate(*expr.first, env);
            double right = evaluate(*expr.second, env);
            double result = 0.0;
            if (expr.binaryOp == '+') result = left + right;
            else if (expr.binaryOp == '-') result = left - right;
            else if (expr.binaryOp == '*') result = left * right;
            else {
                if (right == 0.0) throw EvalFailure("division_by_zero");
                result = left / right;
            }
            if (!std::isfinite(result)) throw EvalFailure("division_by_zero");
            return result;
        }
        case ExprKind::Let: {
            double value = evaluate(*expr.first, env);
            auto nextEnv = env;
            nextEnv[expr.name] = value;
            return evaluate(*expr.second, nextEnv);
        }
        case ExprKind::Call: {
            size_t expected = 0;
            if (expr.name == "abs") expected = 1;
            else if (expr.name == "min" || expr.name == "max" || expr.name == "pow") expected = 2;
            else if (expr.name == "clamp") expected = 3;
            else throw EvalFailure("unknown_function");

            if (expr.args.size() != expected) throw EvalFailure("arity_mismatch");

            std::vector<double> values;
            values.reserve(expr.args.size());
            for (const auto& arg : expr.args) {
                values.push_back(evaluate(*arg, env));
            }

            double result = 0.0;
            if (expr.name == "abs") result = std::fabs(values[0]);
            else if (expr.name == "min") result = std::min(values[0], values[1]);
            else if (expr.name == "max") result = std::max(values[0], values[1]);
            else if (expr.name == "pow") result = std::pow(values[0], values[1]);
            else result = std::min(std::max(values[0], values[1]), values[2]);

            if (!std::isfinite(result)) throw EvalFailure("division_by_zero");
            return result;
        }
    }
    throw EvalFailure("syntax_error");
}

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
            std::unordered_map<std::string, double> env;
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
