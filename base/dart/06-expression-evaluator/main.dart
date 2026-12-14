import 'dart:io';
import 'dart:math' as math;

final class EvalException implements Exception {
  final String code;
  const EvalException(this.code);
}

sealed class Expr {
  const Expr();
}

final class NumExpr extends Expr {
  final double value;
  const NumExpr(this.value);
}

final class VarExpr extends Expr {
  final String name;
  const VarExpr(this.name);
}

final class NegExpr extends Expr {
  final Expr expr;
  const NegExpr(this.expr);
}

final class BinExpr extends Expr {
  final String op;
  final Expr left;
  final Expr right;
  const BinExpr(this.op, this.left, this.right);
}

final class LetExpr extends Expr {
  final String name;
  final Expr value;
  final Expr body;
  const LetExpr(this.name, this.value, this.body);
}

final class CallExpr extends Expr {
  final String name;
  final List<Expr> args;
  const CallExpr(this.name, this.args);
}

bool isWhitespaceUnit(int unit) =>
    unit == 32 || unit == 9 || unit == 10 || unit == 13 || unit == 11 || unit == 12;

List<String> tokenize(String line) {
  final tokens = <String>[];
  var i = 0;
  final len = line.length;
  while (i < len) {
    final unit = line.codeUnitAt(i);
    if (isWhitespaceUnit(unit)) {
      i++;
      continue;
    }
    if (unit == 40 || unit == 41) {
      tokens.add(line[i]);
      i++;
      continue;
    }
    final start = i;
    while (i < len) {
      final c = line.codeUnitAt(i);
      if (isWhitespaceUnit(c) || c == 40 || c == 41) break;
      i++;
    }
    tokens.add(line.substring(start, i));
  }
  return tokens;
}

bool isIdentifier(String token) {
  if (token.isEmpty) return false;
  final c0 = token.codeUnitAt(0);
  if (!((c0 >= 65 && c0 <= 90) || (c0 >= 97 && c0 <= 122) || c0 == 95)) {
    return false;
  }
  for (var i = 1; i < token.length; i++) {
    final c = token.codeUnitAt(i);
    if (!((c >= 65 && c <= 90) ||
        (c >= 97 && c <= 122) ||
        (c >= 48 && c <= 57) ||
        c == 95)) {
      return false;
    }
  }
  return true;
}

bool isNumberToken(String token) {
  final len = token.length;
  if (len == 0) return false;
  var i = 0;
  if (token.codeUnitAt(i) == 45) {
    i++;
    if (i >= len) return false;
  }
  final intStart = i;
  while (i < len && token.codeUnitAt(i) >= 48 && token.codeUnitAt(i) <= 57) {
    i++;
  }
  if (i == intStart) return false;
  if (i == len) return true;
  if (token.codeUnitAt(i) != 46) return false;
  i++;
  final fracStart = i;
  while (i < len && token.codeUnitAt(i) >= 48 && token.codeUnitAt(i) <= 57) {
    i++;
  }
  return i > fracStart && i == len;
}

final class Parser {
  final List<String> tokens;
  int pos = 0;

  Parser(this.tokens);

  Expr parseLine() {
    final expr = _parseExpr();
    if (pos != tokens.length) throw const EvalException('syntax_error');
    return expr;
  }

  Expr _parseExpr() {
    if (pos >= tokens.length) throw const EvalException('syntax_error');
    final tok = tokens[pos++];
    if (tok == ')') throw const EvalException('syntax_error');
    if (tok != '(') {
      if (isNumberToken(tok)) return NumExpr(double.parse(tok));
      if (isIdentifier(tok)) return VarExpr(tok);
      throw const EvalException('syntax_error');
    }

    if (pos >= tokens.length || tokens[pos] == ')') {
      throw const EvalException('syntax_error');
    }
    final head = tokens[pos++];

    if (head == 'let') {
      if (pos >= tokens.length) throw const EvalException('syntax_error');
      final name = tokens[pos++];
      if (!isIdentifier(name)) throw const EvalException('syntax_error');
      final valueExpr = _parseExpr();
      final bodyExpr = _parseExpr();
      if (pos >= tokens.length || tokens[pos++] != ')') {
        throw const EvalException('syntax_error');
      }
      return LetExpr(name, valueExpr, bodyExpr);
    }

    if (head == 'call') {
      if (pos >= tokens.length) throw const EvalException('syntax_error');
      final name = tokens[pos++];
      if (!isIdentifier(name)) throw const EvalException('syntax_error');
      final args = <Expr>[];
      while (pos < tokens.length && tokens[pos] != ')') {
        args.add(_parseExpr());
      }
      if (pos >= tokens.length || tokens[pos++] != ')') {
        throw const EvalException('syntax_error');
      }
      return CallExpr(name, args);
    }

    if (head == 'neg' || head == '+' || head == '-' || head == '*' || head == '/') {
      final args = <Expr>[];
      while (pos < tokens.length && tokens[pos] != ')') {
        args.add(_parseExpr());
      }
      if (pos >= tokens.length || tokens[pos++] != ')') {
        throw const EvalException('syntax_error');
      }
      if (head == 'neg') {
        if (args.length != 1) throw const EvalException('arity_mismatch');
        return NegExpr(args[0]);
      }
      if (args.length != 2) throw const EvalException('arity_mismatch');
      return BinExpr(head, args[0], args[1]);
    }

    throw const EvalException('syntax_error');
  }
}

double evalExpr(Expr expr, Map<String, double> env) {
  switch (expr) {
    case NumExpr(:final value):
      return value;
    case VarExpr(:final name):
      final bound = env[name];
      if (bound == null) throw const EvalException('unbound_variable');
      return bound;
    case NegExpr(:final expr):
      return -evalExpr(expr, env);
    case BinExpr(:final op, :final left, :final right):
      final l = evalExpr(left, env);
      final r = evalExpr(right, env);
      final double out;
      switch (op) {
        case '+':
          out = l + r;
        case '-':
          out = l - r;
        case '*':
          out = l * r;
        case '/':
          if (r == 0.0) throw const EvalException('division_by_zero');
          out = l / r;
        default:
          throw const EvalException('syntax_error');
      }
      if (!out.isFinite) throw const EvalException('division_by_zero');
      return out;
    case LetExpr(:final name, :final value, :final body):
      final val = evalExpr(value, env);
      final child = Map<String, double>.from(env);
      child[name] = val;
      return evalExpr(body, child);
    case CallExpr(:final name, :final args):
      final int expectedArity;
      switch (name) {
        case 'abs':
          expectedArity = 1;
        case 'min':
        case 'max':
        case 'pow':
          expectedArity = 2;
        case 'clamp':
          expectedArity = 3;
        default:
          throw const EvalException('unknown_function');
      }
      if (args.length != expectedArity) {
        throw const EvalException('arity_mismatch');
      }
      final vals = [for (final arg in args) evalExpr(arg, env)];
      final double out;
      switch (name) {
        case 'abs':
          out = vals[0].abs();
        case 'min':
          out = math.min(vals[0], vals[1]);
        case 'max':
          out = math.max(vals[0], vals[1]);
        case 'pow':
          out = math.pow(vals[0], vals[1]).toDouble();
        case 'clamp':
          out = math.min(math.max(vals[0], vals[1]), vals[2]);
        default:
          throw const EvalException('unknown_function');
      }
      if (!out.isFinite) throw const EvalException('division_by_zero');
      return out;
  }
}

void main(List<String> args) {
  if (args.isEmpty) {
    stderr.writeln('Usage: main.dart <input_file>');
    exit(1);
  }

  final lines = File(args[0]).readAsLinesSync();
  final output = <String>[];

  for (final raw in lines) {
    final line = raw.trim();
    if (line.isEmpty || line.startsWith('#')) continue;
    try {
      final expr = Parser(tokenize(line)).parseLine();
      final value = evalExpr(expr, const {});
      final normalized = value.abs() < 1e-12 ? 0.0 : value;
      output.add('ok ${normalized.toStringAsFixed(6)}');
    } on EvalException catch (e) {
      output.add('error ${e.code}');
    } catch (_) {
      output.add('error syntax_error');
    }
  }

  print(output.join('\n'));
}
