import core.stdc.stdlib : exit;
import std.ascii : isWhite;
import std.conv : to;
import std.file : readText;
import std.math : fabs, fmax, fmin, isFinite, pow;
import std.stdio : stderr, writefln;
import std.string : splitLines, strip;

enum ExprKind {
    num,
    variable,
    neg,
    bin,
    letBind,
    call
}

enum BinOp {
    add,
    sub,
    mul,
    div
}

enum EvalErr {
    none,
    syntaxError,
    unboundVariable,
    unknownFunction,
    arityMismatch,
    divisionByZero
}

string errorTag(EvalErr err) {
    final switch (err) {
        case EvalErr.none:
            return "syntax_error";
        case EvalErr.syntaxError:
            return "syntax_error";
        case EvalErr.unboundVariable:
            return "unbound_variable";
        case EvalErr.unknownFunction:
            return "unknown_function";
        case EvalErr.arityMismatch:
            return "arity_mismatch";
        case EvalErr.divisionByZero:
            return "division_by_zero";
    }
}

final class Expr {
    ExprKind kind;
    double num = 0.0;
    string name;
    BinOp op;
    Expr left;
    Expr right;
    Expr[] args;

    this(ExprKind kind) {
        this.kind = kind;
    }
}

string[] tokenizeLine(string line) {
    string[] tokens;
    size_t i = 0;
    size_t len = line.length;
    while (i < len) {
        char ch = line[i];
        if (isWhite(ch)) {
            i++;
            continue;
        }
        if (ch == '(' || ch == ')') {
            tokens ~= line[i .. i + 1];
            i++;
            continue;
        }
        size_t start = i;
        while (i < len && !isWhite(line[i]) && line[i] != '(' && line[i] != ')') {
            i++;
        }
        tokens ~= line[start .. i];
    }
    return tokens;
}

bool isIdentToken(string tok) {
    if (tok.length == 0) {
        return false;
    }
    char first = tok[0];
    if (!((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z') || first == '_')) {
        return false;
    }
    foreach (c; tok[1 .. $]) {
        bool ok = (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_';
        if (!ok) {
            return false;
        }
    }
    return true;
}

bool isNumberToken(string tok) {
    if (tok.length == 0) {
        return false;
    }
    size_t i = 0;
    if (tok[0] == '-') {
        i = 1;
        if (i >= tok.length) {
            return false;
        }
    }
    size_t intDigits = 0;
    while (i < tok.length && tok[i] >= '0' && tok[i] <= '9') {
        intDigits++;
        i++;
    }
    if (intDigits == 0) {
        return false;
    }
    if (i == tok.length) {
        return true;
    }
    if (tok[i] != '.') {
        return false;
    }
    i++;
    size_t fracDigits = 0;
    while (i < tok.length && tok[i] >= '0' && tok[i] <= '9') {
        fracDigits++;
        i++;
    }
    return fracDigits > 0 && i == tok.length;
}

struct Parser {
    string[] tokens;
    size_t pos;

    Expr parseExpr(ref EvalErr err) {
        if (pos >= tokens.length) {
            err = EvalErr.syntaxError;
            return null;
        }
        string tok = tokens[pos++];
        if (tok == ")") {
            err = EvalErr.syntaxError;
            return null;
        }
        if (tok != "(") {
            if (isNumberToken(tok)) {
                auto e = new Expr(ExprKind.num);
                e.num = to!double(tok);
                return e;
            }
            if (isIdentToken(tok)) {
                auto e = new Expr(ExprKind.variable);
                e.name = tok;
                return e;
            }
            err = EvalErr.syntaxError;
            return null;
        }

        if (pos >= tokens.length || tokens[pos] == ")") {
            err = EvalErr.syntaxError;
            return null;
        }
        string head = tokens[pos++];

        if (head == "let") {
            if (pos >= tokens.length) {
                err = EvalErr.syntaxError;
                return null;
            }
            string name = tokens[pos++];
            if (!isIdentToken(name)) {
                err = EvalErr.syntaxError;
                return null;
            }
            Expr valueExpr = parseExpr(err);
            if (valueExpr is null) {
                return null;
            }
            Expr bodyExpr = parseExpr(err);
            if (bodyExpr is null) {
                return null;
            }
            if (pos >= tokens.length || tokens[pos] != ")") {
                err = EvalErr.syntaxError;
                return null;
            }
            pos++;
            auto e = new Expr(ExprKind.letBind);
            e.name = name;
            e.left = valueExpr;
            e.right = bodyExpr;
            return e;
        }

        if (head == "call") {
            if (pos >= tokens.length) {
                err = EvalErr.syntaxError;
                return null;
            }
            string name = tokens[pos++];
            if (!isIdentToken(name)) {
                err = EvalErr.syntaxError;
                return null;
            }
            Expr[] args;
            while (pos < tokens.length && tokens[pos] != ")") {
                Expr arg = parseExpr(err);
                if (arg is null) {
                    return null;
                }
                args ~= arg;
            }
            if (pos >= tokens.length || tokens[pos] != ")") {
                err = EvalErr.syntaxError;
                return null;
            }
            pos++;
            auto e = new Expr(ExprKind.call);
            e.name = name;
            e.args = args;
            return e;
        }

        if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
            Expr[] args;
            while (pos < tokens.length && tokens[pos] != ")") {
                Expr arg = parseExpr(err);
                if (arg is null) {
                    return null;
                }
                args ~= arg;
            }
            if (pos >= tokens.length || tokens[pos] != ")") {
                err = EvalErr.syntaxError;
                return null;
            }
            pos++;
            if (head == "neg") {
                if (args.length != 1) {
                    err = EvalErr.arityMismatch;
                    return null;
                }
                auto e = new Expr(ExprKind.neg);
                e.left = args[0];
                return e;
            }
            if (args.length != 2) {
                err = EvalErr.arityMismatch;
                return null;
            }
            auto e = new Expr(ExprKind.bin);
            if (head == "+") {
                e.op = BinOp.add;
            } else if (head == "-") {
                e.op = BinOp.sub;
            } else if (head == "*") {
                e.op = BinOp.mul;
            } else {
                e.op = BinOp.div;
            }
            e.left = args[0];
            e.right = args[1];
            return e;
        }

        err = EvalErr.syntaxError;
        return null;
    }
}

struct Binding {
    string name;
    double value = 0.0;
}

bool envLookup(const Binding[] env, string name, out double value) {
    value = 0.0;
    for (size_t i = env.length; i > 0; i--) {
        if (env[i - 1].name == name) {
            value = env[i - 1].value;
            return true;
        }
    }
    return false;
}

double evalExpr(const Expr expr, ref Binding[] env, ref EvalErr err) {
    final switch (expr.kind) {
        case ExprKind.num:
            return expr.num;
        case ExprKind.variable: {
            double val = 0.0;
            if (!envLookup(env, expr.name, val)) {
                err = EvalErr.unboundVariable;
                return 0.0;
            }
            return val;
        }
        case ExprKind.neg: {
            double v = evalExpr(expr.left, env, err);
            if (err != EvalErr.none) {
                return 0.0;
            }
            double outVal = -v;
            if (!isFinite(outVal)) {
                err = EvalErr.divisionByZero;
                return 0.0;
            }
            return outVal;
        }
        case ExprKind.bin: {
            double l = evalExpr(expr.left, env, err);
            if (err != EvalErr.none) {
                return 0.0;
            }
            double r = evalExpr(expr.right, env, err);
            if (err != EvalErr.none) {
                return 0.0;
            }
            double outVal = 0.0;
            final switch (expr.op) {
                case BinOp.add:
                    outVal = l + r;
                    break;
                case BinOp.sub:
                    outVal = l - r;
                    break;
                case BinOp.mul:
                    outVal = l * r;
                    break;
                case BinOp.div:
                    if (r == 0.0) {
                        err = EvalErr.divisionByZero;
                        return 0.0;
                    }
                    outVal = l / r;
                    break;
            }
            if (!isFinite(outVal)) {
                err = EvalErr.divisionByZero;
                return 0.0;
            }
            return outVal;
        }
        case ExprKind.letBind: {
            double val = evalExpr(expr.left, env, err);
            if (err != EvalErr.none) {
                return 0.0;
            }
            size_t prevLen = env.length;
            env ~= Binding(expr.name, val);
            double res = evalExpr(expr.right, env, err);
            env.length = prevLen;
            return res;
        }
        case ExprKind.call: {
            size_t expected = 0;
            int fnId = -1;
            if (expr.name == "abs") {
                expected = 1;
                fnId = 0;
            } else if (expr.name == "min") {
                expected = 2;
                fnId = 1;
            } else if (expr.name == "max") {
                expected = 2;
                fnId = 2;
            } else if (expr.name == "pow") {
                expected = 2;
                fnId = 3;
            } else if (expr.name == "clamp") {
                expected = 3;
                fnId = 4;
            } else {
                err = EvalErr.unknownFunction;
                return 0.0;
            }
            if (expr.args.length != expected) {
                err = EvalErr.arityMismatch;
                return 0.0;
            }
            double[3] vals = [0.0, 0.0, 0.0];
            for (size_t i = 0; i < expected; i++) {
                vals[i] = evalExpr(expr.args[i], env, err);
                if (err != EvalErr.none) {
                    return 0.0;
                }
            }
            double outVal = 0.0;
            if (fnId == 0) {
                outVal = fabs(vals[0]);
            } else if (fnId == 1) {
                outVal = fmin(vals[0], vals[1]);
            } else if (fnId == 2) {
                outVal = fmax(vals[0], vals[1]);
            } else if (fnId == 3) {
                outVal = pow(vals[0], vals[1]);
            } else {
                outVal = fmin(fmax(vals[0], vals[1]), vals[2]);
            }
            if (!isFinite(outVal)) {
                err = EvalErr.divisionByZero;
                return 0.0;
            }
            return outVal;
        }
    }
}

void main(string[] args) {
    if (args.length < 2) {
        stderr.writeln("Usage: program <input_file>");
        exit(1);
    }

    string content = readText(args[1]);
    Binding[] env;

    foreach (rawLine; content.splitLines()) {
        string line = strip(rawLine);
        if (line.length == 0 || line[0] == '#') {
            continue;
        }

        string[] tokens = tokenizeLine(line);
        Parser parser = Parser(tokens, 0);
        EvalErr err = EvalErr.none;
        Expr expr = parser.parseExpr(err);
        if (expr !is null && parser.pos != parser.tokens.length) {
            expr = null;
            err = EvalErr.syntaxError;
        }

        if (expr !is null && err == EvalErr.none) {
            env.length = 0;
            double val = evalExpr(expr, env, err);
            if (err == EvalErr.none) {
                double normalized = fabs(val) < 1e-12 ? 0.0 : val;
                writefln("ok %.6f", normalized);
            } else {
                writefln("error %s", errorTag(err));
            }
        } else {
            writefln("error %s", errorTag(err));
        }
    }
}
