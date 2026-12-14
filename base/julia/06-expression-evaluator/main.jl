using Printf

struct EvalError <: Exception
    code::String
end

abstract type ExprNode end

struct NumExpr <: ExprNode
    value::Float64
end

struct VarExpr <: ExprNode
    name::String
end

struct NegExpr <: ExprNode
    inner::ExprNode
end

struct BinExpr <: ExprNode
    op::String
    left::ExprNode
    right::ExprNode
end

struct LetExpr <: ExprNode
    name::String
    value::ExprNode
    body::ExprNode
end

struct CallExpr <: ExprNode
    name::String
    args::Vector{ExprNode}
end

const IDENT_RE = r"^[A-Za-z_][A-Za-z0-9_]*$"
const NUMBER_RE = r"^-?\d+(?:\.\d+)?$"
const BUILTIN_ARITY = Dict(
    "abs" => 1,
    "min" => 2,
    "max" => 2,
    "pow" => 2,
    "clamp" => 3,
)

function tokenize(line::AbstractString)::Vector{String}
    tokens = String[]
    i = firstindex(line)
    last_idx = lastindex(line)
    while i <= last_idx
        ch = line[i]
        if isspace(ch)
            i = nextind(line, i)
            continue
        end
        if ch == '(' || ch == ')'
            push!(tokens, string(ch))
            i = nextind(line, i)
            continue
        end
        j = i
        while j <= last_idx
            c = line[j]
            if isspace(c) || c == '(' || c == ')'
                break
            end
            j = nextind(line, j)
        end
        end_idx = prevind(line, j)
        push!(tokens, String(line[i:end_idx]))
        i = j
    end
    return tokens
end

function parse_line(line::AbstractString)::ExprNode
    tokens = tokenize(line)
    pos = Ref(1)
    total = length(tokens)

    function parse_expr()::ExprNode
        if pos[] > total
            throw(EvalError("syntax_error"))
        end
        tok = tokens[pos[]]
        pos[] += 1
        if tok == ")"
            throw(EvalError("syntax_error"))
        end
        if tok != "("
            if occursin(NUMBER_RE, tok)
                return NumExpr(parse(Float64, tok))
            end
            if occursin(IDENT_RE, tok)
                return VarExpr(tok)
            end
            throw(EvalError("syntax_error"))
        end

        if pos[] > total || tokens[pos[]] == ")"
            throw(EvalError("syntax_error"))
        end
        head = tokens[pos[]]
        pos[] += 1

        if head == "let"
            if pos[] > total
                throw(EvalError("syntax_error"))
            end
            name = tokens[pos[]]
            pos[] += 1
            if !occursin(IDENT_RE, name)
                throw(EvalError("syntax_error"))
            end
            val_expr = parse_expr()
            body_expr = parse_expr()
            if pos[] > total || tokens[pos[]] != ")"
                throw(EvalError("syntax_error"))
            end
            pos[] += 1
            return LetExpr(name, val_expr, body_expr)
        end

        if head == "call"
            if pos[] > total
                throw(EvalError("syntax_error"))
            end
            name = tokens[pos[]]
            pos[] += 1
            if !occursin(IDENT_RE, name)
                throw(EvalError("syntax_error"))
            end
            args = ExprNode[]
            while pos[] <= total && tokens[pos[]] != ")"
                push!(args, parse_expr())
            end
            if pos[] > total || tokens[pos[]] != ")"
                throw(EvalError("syntax_error"))
            end
            pos[] += 1
            return CallExpr(name, args)
        end

        if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/"
            args = ExprNode[]
            while pos[] <= total && tokens[pos[]] != ")"
                push!(args, parse_expr())
            end
            if pos[] > total || tokens[pos[]] != ")"
                throw(EvalError("syntax_error"))
            end
            pos[] += 1
            if head == "neg"
                if length(args) != 1
                    throw(EvalError("arity_mismatch"))
                end
                return NegExpr(args[1])
            end
            if length(args) != 2
                throw(EvalError("arity_mismatch"))
            end
            return BinExpr(head, args[1], args[2])
        end

        throw(EvalError("syntax_error"))
    end

    expr = parse_expr()
    if pos[] != total + 1
        throw(EvalError("syntax_error"))
    end
    return expr
end

function evaluate(expr::NumExpr, env::Dict{String, Float64})::Float64
    return expr.value
end

function evaluate(expr::VarExpr, env::Dict{String, Float64})::Float64
    val = get(env, expr.name, nothing)
    if val === nothing
        throw(EvalError("unbound_variable"))
    end
    return val
end

function evaluate(expr::NegExpr, env::Dict{String, Float64})::Float64
    return -evaluate(expr.inner, env)
end

function evaluate(expr::BinExpr, env::Dict{String, Float64})::Float64
    l = evaluate(expr.left, env)
    r = evaluate(expr.right, env)
    out = if expr.op == "+"
        l + r
    elseif expr.op == "-"
        l - r
    elseif expr.op == "*"
        l * r
    else
        if r == 0.0
            throw(EvalError("division_by_zero"))
        end
        l / r
    end
    if !isfinite(out)
        throw(EvalError("division_by_zero"))
    end
    return out
end

function evaluate(expr::LetExpr, env::Dict{String, Float64})::Float64
    val = evaluate(expr.value, env)
    child = copy(env)
    child[expr.name] = val
    return evaluate(expr.body, child)
end

function evaluate(expr::CallExpr, env::Dict{String, Float64})::Float64
    expected = get(BUILTIN_ARITY, expr.name, -1)
    if expected < 0
        throw(EvalError("unknown_function"))
    end
    if length(expr.args) != expected
        throw(EvalError("arity_mismatch"))
    end
    vals = Float64[evaluate(arg, env) for arg in expr.args]
    out = try
        if expr.name == "abs"
            abs(vals[1])
        elseif expr.name == "min"
            min(vals[1], vals[2])
        elseif expr.name == "max"
            max(vals[1], vals[2])
        elseif expr.name == "pow"
            vals[1] ^ vals[2]
        else
            min(max(vals[1], vals[2]), vals[3])
        end
    catch
        throw(EvalError("division_by_zero"))
    end
    if !isfinite(out)
        throw(EvalError("division_by_zero"))
    end
    return out
end

function main()
    if length(ARGS) < 1
        println(stderr, "Usage: main.jl <input_file>")
        exit(1)
    end

    io = IOBuffer()
    for raw in eachline(ARGS[1])
        line = strip(raw)
        if isempty(line) || startswith(line, "#")
            continue
        end
        try
            val = evaluate(parse_line(line), Dict{String, Float64}())
            normalized = abs(val) < 1e-12 ? 0.0 : val
            @printf(io, "ok %.6f\n", normalized)
        catch err
            if err isa EvalError
                println(io, "error ", err.code)
            else
                println(io, "error syntax_error")
            end
        end
    end
    print(stdout, String(take!(io)))
end

main()
