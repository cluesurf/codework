const std = @import("std");

const BinaryOp = enum {
    add,
    sub,
    mul,
    div,
};

const Expr = union(enum) {
    number: f64,
    variable: []const u8,
    negate: *const Expr,
    binary: struct {
        op: BinaryOp,
        left: *const Expr,
        right: *const Expr,
    },
    let_bind: struct {
        name: []const u8,
        value: *const Expr,
        body: *const Expr,
    },
    call: struct {
        name: []const u8,
        args: []const *const Expr,
    },
};

const EnvNode = struct {
    name: []const u8,
    value: f64,
    parent: ?*const EnvNode,
};

const EvalError = error{
    SyntaxError,
    UnboundVariable,
    UnknownFunction,
    ArityMismatch,
    DivisionByZero,
    OutOfMemory,
};

fn isWhitespace(ch: u8) bool {
    return ch == ' ' or ch == '\t' or ch == '\r' or ch == '\n' or ch == 0x0b or ch == 0x0c;
}

fn isIdentifier(token: []const u8) bool {
    if (token.len == 0) return false;
    const first = token[0];
    const first_ok = (first >= 'A' and first <= 'Z') or (first >= 'a' and first <= 'z') or first == '_';
    if (!first_ok) return false;
    for (token[1..]) |ch| {
        const ok = (ch >= 'A' and ch <= 'Z') or (ch >= 'a' and ch <= 'z') or (ch >= '0' and ch <= '9') or ch == '_';
        if (!ok) return false;
    }
    return true;
}

fn isNumberLiteral(token: []const u8) bool {
    if (token.len == 0) return false;
    var index: usize = 0;
    if (token[0] == '-') index = 1;
    const int_start = index;
    while (index < token.len and token[index] >= '0' and token[index] <= '9') : (index += 1) {}
    if (index == int_start) return false;
    if (index == token.len) return true;
    if (token[index] != '.') return false;
    index += 1;
    const frac_start = index;
    while (index < token.len and token[index] >= '0' and token[index] <= '9') : (index += 1) {}
    return index > frac_start and index == token.len;
}

fn tokenize(allocator: std.mem.Allocator, line: []const u8) ![]const []const u8 {
    var tokens: std.ArrayListUnmanaged([]const u8) = .{};
    var index: usize = 0;
    while (index < line.len) {
        const ch = line[index];
        if (isWhitespace(ch)) {
            index += 1;
            continue;
        }
        if (ch == '(' or ch == ')') {
            try tokens.append(allocator, line[index .. index + 1]);
            index += 1;
            continue;
        }
        const start = index;
        while (index < line.len and !isWhitespace(line[index]) and line[index] != '(' and line[index] != ')') : (index += 1) {}
        try tokens.append(allocator, line[start..index]);
    }
    return tokens.toOwnedSlice(allocator);
}

const Parser = struct {
    allocator: std.mem.Allocator,
    tokens: []const []const u8,
    position: usize = 0,

    fn allocExpr(self: *Parser, value: Expr) !*const Expr {
        const ptr = try self.allocator.create(Expr);
        ptr.* = value;
        return ptr;
    }

    fn parseExpr(self: *Parser) EvalError!*const Expr {
        if (self.position >= self.tokens.len) return error.SyntaxError;
        const token = self.tokens[self.position];
        self.position += 1;

        if (std.mem.eql(u8, token, ")")) return error.SyntaxError;
        if (!std.mem.eql(u8, token, "(")) {
            if (isNumberLiteral(token)) {
                const value = std.fmt.parseFloat(f64, token) catch return error.SyntaxError;
                return self.allocExpr(.{ .number = value });
            }
            if (isIdentifier(token)) {
                return self.allocExpr(.{ .variable = token });
            }
            return error.SyntaxError;
        }

        if (self.position >= self.tokens.len or std.mem.eql(u8, self.tokens[self.position], ")")) {
            return error.SyntaxError;
        }
        const head = self.tokens[self.position];
        self.position += 1;

        if (std.mem.eql(u8, head, "let")) {
            if (self.position >= self.tokens.len) return error.SyntaxError;
            const name = self.tokens[self.position];
            self.position += 1;
            if (!isIdentifier(name)) return error.SyntaxError;
            const value = try self.parseExpr();
            const body = try self.parseExpr();
            if (self.position >= self.tokens.len or !std.mem.eql(u8, self.tokens[self.position], ")")) {
                return error.SyntaxError;
            }
            self.position += 1;
            return self.allocExpr(.{ .let_bind = .{ .name = name, .value = value, .body = body } });
        }

        if (std.mem.eql(u8, head, "call")) {
            if (self.position >= self.tokens.len) return error.SyntaxError;
            const name = self.tokens[self.position];
            self.position += 1;
            if (!isIdentifier(name)) return error.SyntaxError;
            var args: std.ArrayListUnmanaged(*const Expr) = .{};
            while (self.position < self.tokens.len and !std.mem.eql(u8, self.tokens[self.position], ")")) {
                try args.append(self.allocator, try self.parseExpr());
            }
            if (self.position >= self.tokens.len or !std.mem.eql(u8, self.tokens[self.position], ")")) {
                return error.SyntaxError;
            }
            self.position += 1;
            return self.allocExpr(.{ .call = .{
                .name = name,
                .args = try args.toOwnedSlice(self.allocator),
            } });
        }

        const is_neg = std.mem.eql(u8, head, "neg");
        const maybe_op: ?BinaryOp = if (std.mem.eql(u8, head, "+"))
            .add
        else if (std.mem.eql(u8, head, "-"))
            .sub
        else if (std.mem.eql(u8, head, "*"))
            .mul
        else if (std.mem.eql(u8, head, "/"))
            .div
        else
            null;

        if (is_neg or maybe_op != null) {
            var args: std.ArrayListUnmanaged(*const Expr) = .{};
            while (self.position < self.tokens.len and !std.mem.eql(u8, self.tokens[self.position], ")")) {
                try args.append(self.allocator, try self.parseExpr());
            }
            if (self.position >= self.tokens.len or !std.mem.eql(u8, self.tokens[self.position], ")")) {
                return error.SyntaxError;
            }
            self.position += 1;

            if (is_neg) {
                if (args.items.len != 1) return error.ArityMismatch;
                return self.allocExpr(.{ .negate = args.items[0] });
            }
            if (args.items.len != 2) return error.ArityMismatch;
            return self.allocExpr(.{ .binary = .{
                .op = maybe_op.?,
                .left = args.items[0],
                .right = args.items[1],
            } });
        }

        return error.SyntaxError;
    }
};

fn lookupEnv(env: ?*const EnvNode, name: []const u8) ?f64 {
    var cursor = env;
    while (cursor) |node| {
        if (std.mem.eql(u8, node.name, name)) return node.value;
        cursor = node.parent;
    }
    return null;
}

fn evalExpr(expr: *const Expr, env: ?*const EnvNode) EvalError!f64 {
    switch (expr.*) {
        .number => |value| return value,
        .variable => |name| return lookupEnv(env, name) orelse error.UnboundVariable,
        .negate => |inner| {
            const value = -(try evalExpr(inner, env));
            if (!std.math.isFinite(value)) return error.DivisionByZero;
            return value;
        },
        .binary => |bin| {
            const left = try evalExpr(bin.left, env);
            const right = try evalExpr(bin.right, env);
            const result = switch (bin.op) {
                .add => left + right,
                .sub => left - right,
                .mul => left * right,
                .div => blk: {
                    if (right == 0.0) return error.DivisionByZero;
                    break :blk left / right;
                },
            };
            if (!std.math.isFinite(result)) return error.DivisionByZero;
            return result;
        },
        .let_bind => |binding| {
            const value = try evalExpr(binding.value, env);
            const next_env = EnvNode{
                .name = binding.name,
                .value = value,
                .parent = env,
            };
            return evalExpr(binding.body, &next_env);
        },
        .call => |call| {
            const Builtin = enum { abs, min, max, pow, clamp };
            const builtin: Builtin = if (std.mem.eql(u8, call.name, "abs"))
                .abs
            else if (std.mem.eql(u8, call.name, "min"))
                .min
            else if (std.mem.eql(u8, call.name, "max"))
                .max
            else if (std.mem.eql(u8, call.name, "pow"))
                .pow
            else if (std.mem.eql(u8, call.name, "clamp"))
                .clamp
            else
                return error.UnknownFunction;

            const expected_arity: usize = switch (builtin) {
                .abs => 1,
                .min, .max, .pow => 2,
                .clamp => 3,
            };
            if (call.args.len != expected_arity) return error.ArityMismatch;

            const result: f64 = switch (builtin) {
                .abs => @abs(try evalExpr(call.args[0], env)),
                .min => blk: {
                    const a = try evalExpr(call.args[0], env);
                    const b = try evalExpr(call.args[1], env);
                    break :blk @min(a, b);
                },
                .max => blk: {
                    const a = try evalExpr(call.args[0], env);
                    const b = try evalExpr(call.args[1], env);
                    break :blk @max(a, b);
                },
                .pow => blk: {
                    const base = try evalExpr(call.args[0], env);
                    const exp = try evalExpr(call.args[1], env);
                    break :blk std.math.pow(f64, base, exp);
                },
                .clamp => blk: {
                    const value = try evalExpr(call.args[0], env);
                    const lo = try evalExpr(call.args[1], env);
                    const hi = try evalExpr(call.args[2], env);
                    break :blk @min(@max(value, lo), hi);
                },
            };
            if (!std.math.isFinite(result)) return error.DivisionByZero;
            return result;
        },
    }
}

fn evaluateLine(allocator: std.mem.Allocator, line: []const u8) EvalError!f64 {
    const tokens = try tokenize(allocator, line);
    var parser = Parser{
        .allocator = allocator,
        .tokens = tokens,
    };
    const root = try parser.parseExpr();
    if (parser.position != tokens.len) return error.SyntaxError;
    return evalExpr(root, null);
}

pub fn main() !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();

    const args = try std.process.argsAlloc(allocator);
    defer std.process.argsFree(allocator, args);

    if (args.len < 2) {
        try std.io.getStdErr().writeAll("Usage: main <input_file>\n");
        std.process.exit(1);
    }

    const content = try std.fs.cwd().readFileAlloc(allocator, args[1], std.math.maxInt(usize));
    defer allocator.free(content);

    var arena = std.heap.ArenaAllocator.init(allocator);
    defer arena.deinit();

    var buffered = std.io.bufferedWriter(std.io.getStdOut().writer());
    const stdout = buffered.writer();

    var lines = std.mem.splitScalar(u8, content, '\n');
    while (lines.next()) |raw_line| {
        const line = std.mem.trim(u8, raw_line, " \t\r\n");
        if (line.len == 0 or line[0] == '#') continue;

        _ = arena.reset(.retain_capacity);
        if (evaluateLine(arena.allocator(), line)) |value| {
            const normalized = if (@abs(value) < 1e-12) 0.0 else value;
            try stdout.print("ok {d:.6}\n", .{normalized});
        } else |err| {
            const tag: []const u8 = switch (err) {
                error.SyntaxError => "syntax_error",
                error.UnboundVariable => "unbound_variable",
                error.UnknownFunction => "unknown_function",
                error.ArityMismatch => "arity_mismatch",
                error.DivisionByZero => "division_by_zero",
                error.OutOfMemory => return err,
            };
            try stdout.print("error {s}\n", .{tag});
        }
    }

    try buffered.flush();
}
