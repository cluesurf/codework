import Foundation

enum EvalError: Error {
    case syntaxError
    case unboundVariable
    case unknownFunction
    case arityMismatch
    case divisionByZero

    var tag: String {
        switch self {
        case .syntaxError: return "syntax_error"
        case .unboundVariable: return "unbound_variable"
        case .unknownFunction: return "unknown_function"
        case .arityMismatch: return "arity_mismatch"
        case .divisionByZero: return "division_by_zero"
        }
    }
}

enum BinOp {
    case add, sub, mul, div
}

indirect enum Expr {
    case number(Double)
    case variable(String)
    case neg(Expr)
    case binary(BinOp, Expr, Expr)
    case letBind(String, Expr, Expr)
    case call(String, [Expr])
}

func isAsciiWhitespace(_ byte: UInt8) -> Bool {
    return byte == 32 || byte == 9 || byte == 10 || byte == 13 || byte == 11 || byte == 12
}

func tokenize(_ line: String) -> [String] {
    let bytes = Array(line.utf8)
    var tokens: [String] = []
    var i = 0
    while i < bytes.count {
        let ch = bytes[i]
        if isAsciiWhitespace(ch) {
            i += 1
            continue
        }
        if ch == 40 {
            tokens.append("(")
            i += 1
            continue
        }
        if ch == 41 {
            tokens.append(")")
            i += 1
            continue
        }
        let start = i
        while i < bytes.count && !isAsciiWhitespace(bytes[i]) && bytes[i] != 40 && bytes[i] != 41 {
            i += 1
        }
        tokens.append(String(decoding: bytes[start..<i], as: UTF8.self))
    }
    return tokens
}

func isIdent(_ token: String) -> Bool {
    let bytes = Array(token.utf8)
    guard !bytes.isEmpty else { return false }
    let first = bytes[0]
    let validFirst = (first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first == 95
    if !validFirst { return false }
    for b in bytes.dropFirst() {
        let valid = (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95
        if !valid { return false }
    }
    return true
}

func isNumberToken(_ token: String) -> Bool {
    let bytes = Array(token.utf8)
    guard !bytes.isEmpty else { return false }
    var i = 0
    if bytes[i] == 45 {
        i += 1
        if i >= bytes.count { return false }
    }
    let intStart = i
    while i < bytes.count && bytes[i] >= 48 && bytes[i] <= 57 {
        i += 1
    }
    if i == intStart { return false }
    if i == bytes.count { return true }
    if bytes[i] != 46 { return false }
    i += 1
    let fracStart = i
    while i < bytes.count && bytes[i] >= 48 && bytes[i] <= 57 {
        i += 1
    }
    return i > fracStart && i == bytes.count
}

struct Parser {
    let tokens: [String]
    var pos: Int = 0

    mutating func parseLine() throws -> Expr {
        let expr = try parseExpr()
        if pos != tokens.count {
            throw EvalError.syntaxError
        }
        return expr
    }

    mutating func parseExpr() throws -> Expr {
        guard pos < tokens.count else { throw EvalError.syntaxError }
        let tok = tokens[pos]
        pos += 1

        if tok == ")" {
            throw EvalError.syntaxError
        }
        if tok != "(" {
            if isNumberToken(tok), let value = Double(tok) {
                return .number(value)
            }
            if isIdent(tok) {
                return .variable(tok)
            }
            throw EvalError.syntaxError
        }

        guard pos < tokens.count && tokens[pos] != ")" else {
            throw EvalError.syntaxError
        }
        let head = tokens[pos]
        pos += 1

        if head == "let" {
            guard pos < tokens.count else { throw EvalError.syntaxError }
            let name = tokens[pos]
            pos += 1
            guard isIdent(name) else { throw EvalError.syntaxError }
            let valueExpr = try parseExpr()
            let bodyExpr = try parseExpr()
            guard pos < tokens.count && tokens[pos] == ")" else {
                throw EvalError.syntaxError
            }
            pos += 1
            return .letBind(name, valueExpr, bodyExpr)
        }

        if head == "call" {
            guard pos < tokens.count else { throw EvalError.syntaxError }
            let name = tokens[pos]
            pos += 1
            guard isIdent(name) else { throw EvalError.syntaxError }
            var args: [Expr] = []
            while pos < tokens.count && tokens[pos] != ")" {
                args.append(try parseExpr())
            }
            guard pos < tokens.count && tokens[pos] == ")" else {
                throw EvalError.syntaxError
            }
            pos += 1
            return .call(name, args)
        }

        if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
            var args: [Expr] = []
            while pos < tokens.count && tokens[pos] != ")" {
                args.append(try parseExpr())
            }
            guard pos < tokens.count && tokens[pos] == ")" else {
                throw EvalError.syntaxError
            }
            pos += 1
            if head == "neg" {
                guard args.count == 1 else { throw EvalError.arityMismatch }
                return .neg(args[0])
            }
            guard args.count == 2 else { throw EvalError.arityMismatch }
            let op: BinOp
            switch head {
            case "+": op = .add
            case "-": op = .sub
            case "*": op = .mul
            default: op = .div
            }
            return .binary(op, args[0], args[1])
        }

        throw EvalError.syntaxError
    }
}

func evalExpr(_ expr: Expr, env: [String: Double]) throws -> Double {
    switch expr {
    case .number(let v):
        return v
    case .variable(let name):
        guard let v = env[name] else { throw EvalError.unboundVariable }
        return v
    case .neg(let inner):
        return -(try evalExpr(inner, env: env))
    case .binary(let op, let left, let right):
        let l = try evalExpr(left, env: env)
        let r = try evalExpr(right, env: env)
        let out: Double
        switch op {
        case .add: out = l + r
        case .sub: out = l - r
        case .mul: out = l * r
        case .div:
            if r == 0.0 { throw EvalError.divisionByZero }
            out = l / r
        }
        if !out.isFinite { throw EvalError.divisionByZero }
        return out
    case .letBind(let name, let valueExpr, let bodyExpr):
        let val = try evalExpr(valueExpr, env: env)
        var child = env
        child[name] = val
        return try evalExpr(bodyExpr, env: child)
    case .call(let name, let args):
        let expectedArity: Int
        switch name {
        case "abs": expectedArity = 1
        case "min", "max", "pow": expectedArity = 2
        case "clamp": expectedArity = 3
        default: throw EvalError.unknownFunction
        }
        guard args.count == expectedArity else { throw EvalError.arityMismatch }
        var vals: [Double] = []
        vals.reserveCapacity(args.count)
        for arg in args {
            vals.append(try evalExpr(arg, env: env))
        }
        let out: Double
        switch name {
        case "abs": out = abs(vals[0])
        case "min": out = min(vals[0], vals[1])
        case "max": out = max(vals[0], vals[1])
        case "pow": out = Foundation.pow(vals[0], vals[1])
        default: out = min(max(vals[0], vals[1]), vals[2])
        }
        if !out.isFinite { throw EvalError.divisionByZero }
        return out
    }
}

let args = CommandLine.arguments
guard args.count >= 2 else {
    fputs("Usage: main <input_file>\n", stderr)
    exit(1)
}

let content: String
do {
    content = try String(contentsOfFile: args[1], encoding: .utf8)
} catch {
    fputs("Failed to read \(args[1]): \(error)\n", stderr)
    exit(1)
}

let posixLocale = Locale(identifier: "en_US_POSIX")
var outputLines: [String] = []
for rawLine in content.split(omittingEmptySubsequences: false, whereSeparator: { $0 == "\n" || $0 == "\r" }) {
    let line = rawLine.trimmingCharacters(in: .whitespacesAndNewlines)
    if line.isEmpty || line.hasPrefix("#") {
        continue
    }
    do {
        var parser = Parser(tokens: tokenize(line))
        let expr = try parser.parseLine()
        let value = try evalExpr(expr, env: [:])
        let normalized = abs(value) < 1e-12 ? 0.0 : value
        let formatted = String(format: "%.6f", locale: posixLocale, normalized)
        outputLines.append("ok \(formatted)")
    } catch let error as EvalError {
        outputLines.append("error \(error.tag)")
    } catch {
        outputLines.append("error syntax_error")
    }
}

print(outputLines.joined(separator: "\n"))
