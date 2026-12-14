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
    let utf8 = line.utf8
    var tokens: [String] = []
    var idx = utf8.startIndex
    let end = utf8.endIndex
    while idx < end {
        let ch = utf8[idx]
        if isAsciiWhitespace(ch) {
            utf8.formIndex(after: &idx)
            continue
        }
        if ch == 40 {
            tokens.append("(")
            utf8.formIndex(after: &idx)
            continue
        }
        if ch == 41 {
            tokens.append(")")
            utf8.formIndex(after: &idx)
            continue
        }
        let start = idx
        while idx < end && !isAsciiWhitespace(utf8[idx]) && utf8[idx] != 40 && utf8[idx] != 41 {
            utf8.formIndex(after: &idx)
        }
        tokens.append(String(decoding: utf8[start..<idx], as: UTF8.self))
    }
    return tokens
}

func isIdent(_ token: String) -> Bool {
    let utf8 = token.utf8
    var idx = utf8.startIndex
    let end = utf8.endIndex
    guard idx < end else { return false }
    let first = utf8[idx]
    let validFirst = (first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first == 95
    if !validFirst { return false }
    utf8.formIndex(after: &idx)
    while idx < end {
        let b = utf8[idx]
        let valid = (b >= 65 && b <= 90) || (b >= 97 && b <= 122) || (b >= 48 && b <= 57) || b == 95
        if !valid { return false }
        utf8.formIndex(after: &idx)
    }
    return true
}

func isNumberToken(_ token: String) -> Bool {
    let utf8 = token.utf8
    var idx = utf8.startIndex
    let end = utf8.endIndex
    guard idx < end else { return false }
    if utf8[idx] == 45 {
        utf8.formIndex(after: &idx)
        if idx >= end { return false }
    }
    let intStart = idx
    while idx < end && utf8[idx] >= 48 && utf8[idx] <= 57 {
        utf8.formIndex(after: &idx)
    }
    if idx == intStart { return false }
    if idx == end { return true }
    if utf8[idx] != 46 { return false }
    utf8.formIndex(after: &idx)
    let fracStart = idx
    while idx < end && utf8[idx] >= 48 && utf8[idx] <= 57 {
        utf8.formIndex(after: &idx)
    }
    return idx > fracStart && idx == end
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

func evalExpr(_ expr: Expr, env: inout [(String, Double)]) throws -> Double {
    switch expr {
    case .number(let v):
        return v
    case .variable(let name):
        var idx = env.count - 1
        while idx >= 0 {
            if env[idx].0 == name {
                return env[idx].1
            }
            idx -= 1
        }
        throw EvalError.unboundVariable
    case .neg(let inner):
        return -(try evalExpr(inner, env: &env))
    case .binary(let op, let left, let right):
        let l = try evalExpr(left, env: &env)
        let r = try evalExpr(right, env: &env)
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
        let val = try evalExpr(valueExpr, env: &env)
        env.append((name, val))
        do {
            let result = try evalExpr(bodyExpr, env: &env)
            env.removeLast()
            return result
        } catch {
            env.removeLast()
            throw error
        }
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
            vals.append(try evalExpr(arg, env: &env))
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

func evaluateLine(_ line: String) throws -> Double {
    var parser = Parser(tokens: tokenize(line))
    let expr = try parser.parseLine()
    var env: [(String, Double)] = []
    return try evalExpr(expr, env: &env)
}
