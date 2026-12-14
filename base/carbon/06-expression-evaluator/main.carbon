import Core library "io";
import Cpp inline """
#include <algorithm>
#include <cctype>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <memory>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>

static std::vector<std::string> g_args;
__attribute__((constructor))
static void capture_args(int argc, char** argv) {
  g_args.assign(argv, argv + argc);
}
int ArgCount() { return static_cast<int>(g_args.size()); }
std::string GetArg(int i) { return g_args[i]; }

struct EvalError : std::runtime_error {
  std::string tag;
  explicit EvalError(std::string t) : std::runtime_error(t), tag(std::move(t)) {}
};

enum class ExprKind { Number, Variable, Negate, Binary, Let, Call };

struct ExprNode {
  ExprKind kind;
  double num_val = 0.0;
  char op = 0;
  std::string name;
  std::unique_ptr<ExprNode> first;
  std::unique_ptr<ExprNode> second;
  std::vector<std::unique_ptr<ExprNode>> args;
};

static std::vector<std::string> Tokenize(const std::string& src) {
  std::vector<std::string> tokens;
  size_t i = 0;
  while (i < src.size()) {
    unsigned char ch = static_cast<unsigned char>(src[i]);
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
    while (i < src.size()) {
      unsigned char c = static_cast<unsigned char>(src[i]);
      if (std::isspace(c) || c == '(' || c == ')') break;
      ++i;
    }
    tokens.push_back(src.substr(start, i - start));
  }
  return tokens;
}

static bool IsIdent(const std::string& tok) {
  if (tok.empty()) return false;
  unsigned char first = static_cast<unsigned char>(tok[0]);
  if (!(std::isalpha(first) || first == '_')) return false;
  for (size_t i = 1; i < tok.size(); ++i) {
    unsigned char c = static_cast<unsigned char>(tok[i]);
    if (!(std::isalnum(c) || c == '_')) return false;
  }
  return true;
}

static bool IsNumberLiteral(const std::string& tok) {
  if (tok.empty()) return false;
  size_t i = 0;
  if (tok[i] == '-') {
    ++i;
    if (i == tok.size()) return false;
  }
  size_t int_digits = 0;
  while (i < tok.size() && std::isdigit(static_cast<unsigned char>(tok[i]))) {
    ++i;
    ++int_digits;
  }
  if (int_digits == 0) return false;
  if (i == tok.size()) return true;
  if (tok[i] != '.') return false;
  ++i;
  size_t frac_digits = 0;
  while (i < tok.size() && std::isdigit(static_cast<unsigned char>(tok[i]))) {
    ++i;
    ++frac_digits;
  }
  return frac_digits > 0 && i == tok.size();
}

struct Parser {
  const std::vector<std::string>& tokens;
  size_t pos = 0;

  std::unique_ptr<ExprNode> ParseExpr() {
    if (pos >= tokens.size()) throw EvalError("syntax_error");
    const std::string& tok = tokens[pos++];
    if (tok == ")") throw EvalError("syntax_error");
    if (tok != "(") {
      if (IsNumberLiteral(tok)) {
        auto node = std::make_unique<ExprNode>();
        node->kind = ExprKind::Number;
        node->num_val = std::strtod(tok.c_str(), nullptr);
        return node;
      }
      if (IsIdent(tok)) {
        auto node = std::make_unique<ExprNode>();
        node->kind = ExprKind::Variable;
        node->name = tok;
        return node;
      }
      throw EvalError("syntax_error");
    }

    if (pos >= tokens.size() || tokens[pos] == ")") throw EvalError("syntax_error");
    const std::string& head = tokens[pos++];

    if (head == "let") {
      if (pos >= tokens.size()) throw EvalError("syntax_error");
      const std::string& name = tokens[pos++];
      if (!IsIdent(name)) throw EvalError("syntax_error");
      auto val = ParseExpr();
      auto body = ParseExpr();
      if (pos >= tokens.size() || tokens[pos++] != ")") throw EvalError("syntax_error");
      auto node = std::make_unique<ExprNode>();
      node->kind = ExprKind::Let;
      node->name = name;
      node->first = std::move(val);
      node->second = std::move(body);
      return node;
    }

    if (head == "call") {
      if (pos >= tokens.size()) throw EvalError("syntax_error");
      const std::string& name = tokens[pos++];
      if (!IsIdent(name)) throw EvalError("syntax_error");
      auto node = std::make_unique<ExprNode>();
      node->kind = ExprKind::Call;
      node->name = name;
      while (pos < tokens.size() && tokens[pos] != ")") {
        node->args.push_back(ParseExpr());
      }
      if (pos >= tokens.size() || tokens[pos++] != ")") throw EvalError("syntax_error");
      return node;
    }

    if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
      std::vector<std::unique_ptr<ExprNode>> args;
      while (pos < tokens.size() && tokens[pos] != ")") {
        args.push_back(ParseExpr());
      }
      if (pos >= tokens.size() || tokens[pos++] != ")") throw EvalError("syntax_error");
      if (head == "neg") {
        if (args.size() != 1) throw EvalError("arity_mismatch");
        auto node = std::make_unique<ExprNode>();
        node->kind = ExprKind::Negate;
        node->first = std::move(args[0]);
        return node;
      }
      if (args.size() != 2) throw EvalError("arity_mismatch");
      auto node = std::make_unique<ExprNode>();
      node->kind = ExprKind::Binary;
      node->op = head[0];
      node->first = std::move(args[0]);
      node->second = std::move(args[1]);
      return node;
    }

    throw EvalError("syntax_error");
  }
};

static double Evaluate(const ExprNode& expr, const std::unordered_map<std::string, double>& env) {
  switch (expr.kind) {
    case ExprKind::Number:
      return expr.num_val;
    case ExprKind::Variable: {
      auto it = env.find(expr.name);
      if (it == env.end()) throw EvalError("unbound_variable");
      return it->second;
    }
    case ExprKind::Negate: {
      double v = -Evaluate(*expr.first, env);
      if (!std::isfinite(v)) throw EvalError("division_by_zero");
      return v;
    }
    case ExprKind::Binary: {
      double l = Evaluate(*expr.first, env);
      double r = Evaluate(*expr.second, env);
      double out = 0.0;
      if (expr.op == '+') out = l + r;
      else if (expr.op == '-') out = l - r;
      else if (expr.op == '*') out = l * r;
      else {
        if (r == 0.0) throw EvalError("division_by_zero");
        out = l / r;
      }
      if (!std::isfinite(out)) throw EvalError("division_by_zero");
      return out;
    }
    case ExprKind::Let: {
      double v = Evaluate(*expr.first, env);
      auto next_env = env;
      next_env[expr.name] = v;
      return Evaluate(*expr.second, next_env);
    }
    case ExprKind::Call: {
      size_t expected = 0;
      if (expr.name == "abs") expected = 1;
      else if (expr.name == "min" || expr.name == "max" || expr.name == "pow") expected = 2;
      else if (expr.name == "clamp") expected = 3;
      else throw EvalError("unknown_function");
      if (expr.args.size() != expected) throw EvalError("arity_mismatch");

      std::vector<double> vals;
      vals.reserve(expr.args.size());
      for (const auto& a : expr.args) vals.push_back(Evaluate(*a, env));

      double out = 0.0;
      if (expr.name == "abs") out = std::fabs(vals[0]);
      else if (expr.name == "min") out = std::min(vals[0], vals[1]);
      else if (expr.name == "max") out = std::max(vals[0], vals[1]);
      else if (expr.name == "pow") out = std::pow(vals[0], vals[1]);
      else out = std::min(std::max(vals[0], vals[1]), vals[2]);

      if (!std::isfinite(out)) throw EvalError("division_by_zero");
      return out;
    }
  }
  throw EvalError("syntax_error");
}

static std::string Trim(const std::string& s) {
  size_t a = 0;
  while (a < s.size() && std::isspace(static_cast<unsigned char>(s[a]))) ++a;
  size_t b = s.size();
  while (b > a && std::isspace(static_cast<unsigned char>(s[b - 1]))) --b;
  return s.substr(a, b - a);
}

int RunEvaluator(const std::string& path) {
  std::ifstream input(path);
  if (!input) {
    std::fprintf(stderr, "Failed to open %s\n", path.c_str());
    return 1;
  }
  std::string raw;
  while (std::getline(input, raw)) {
    std::string line = Trim(raw);
    if (line.empty() || line[0] == '#') continue;
    try {
      auto tokens = Tokenize(line);
      Parser parser{tokens, 0};
      auto expr = parser.ParseExpr();
      if (parser.pos != tokens.size()) throw EvalError("syntax_error");
      std::unordered_map<std::string, double> env;
      double val = Evaluate(*expr, env);
      double normalized = std::fabs(val) < 1e-12 ? 0.0 : val;
      std::printf("ok %.6f\n", normalized);
    } catch (const EvalError& err) {
      std::printf("error %s\n", err.tag.c_str());
    } catch (...) {
      std::printf("error syntax_error\n");
    }
  }
  return 0;
}
""";

fn Run() -> i32 {
  if (Cpp.ArgCount() < 2) {
    Core.Print("Usage: program <input_file>");
    return 1;
  }
  return Cpp.RunEvaluator(Cpp.GetArg(1));
}
