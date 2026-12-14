IDENT_RE  = /\A[A-Za-z_][A-Za-z0-9_]*\z/
NUMBER_RE = /\A-?\d+(?:\.\d+)?\z/

BUILTIN_ARITY = {
  "abs"   => 1,
  "min"   => 2,
  "max"   => 2,
  "pow"   => 2,
  "clamp" => 3,
}

class EvalFailure < Exception
  getter code : String

  def initialize(@code : String)
    super(@code)
  end
end

abstract class Expr
end

class NumExpr < Expr
  getter value : Float64

  def initialize(@value : Float64)
  end
end

class VarExpr < Expr
  getter name : String

  def initialize(@name : String)
  end
end

class NegExpr < Expr
  getter inner : Expr

  def initialize(@inner : Expr)
  end
end

class BinExpr < Expr
  getter op : String
  getter left : Expr
  getter right : Expr

  def initialize(@op : String, @left : Expr, @right : Expr)
  end
end

class LetExpr < Expr
  getter name : String
  getter value : Expr
  getter body : Expr

  def initialize(@name : String, @value : Expr, @body : Expr)
  end
end

class CallExpr < Expr
  getter name : String
  getter args : Array(Expr)

  def initialize(@name : String, @args : Array(Expr))
  end
end

def whitespace_char?(ch : Char) : Bool
  ch == ' ' || ch == '\t' || ch == '\r' || ch == '\n' || ch == '\v' || ch == '\f'
end

def tokenize(line : String) : Array(String)
  tokens = [] of String
  i = 0
  n = line.size
  while i < n
    ch = line[i]
    if whitespace_char?(ch)
      i += 1
      next
    end
    if ch == '(' || ch == ')'
      tokens << ch.to_s
      i += 1
      next
    end
    last = i
    while last < n && !whitespace_char?(line[last]) && line[last] != '(' && line[last] != ')'
      last += 1
    end
    tokens << line[i...last]
    i = last
  end
  tokens
end

class Parser
  def initialize(@tokens : Array(String))
    @pos = 0
    @total = @tokens.size
  end

  def parse : Expr
    expr = parse_expr
    raise EvalFailure.new("syntax_error") if @pos != @total

    expr
  end

  private def parse_expr : Expr
    raise EvalFailure.new("syntax_error") if @pos >= @total

    tok = @tokens[@pos]
    @pos += 1
    raise EvalFailure.new("syntax_error") if tok == ")"

    if tok != "("
      if NUMBER_RE.matches?(tok)
        begin
          return NumExpr.new(tok.to_f64)
        rescue ArgumentError
          raise EvalFailure.new("syntax_error")
        end
      end
      return VarExpr.new(tok) if IDENT_RE.matches?(tok)

      raise EvalFailure.new("syntax_error")
    end

    raise EvalFailure.new("syntax_error") if @pos >= @total || @tokens[@pos] == ")"

    head = @tokens[@pos]
    @pos += 1

    if head == "let"
      raise EvalFailure.new("syntax_error") if @pos >= @total

      name = @tokens[@pos]
      @pos += 1
      raise EvalFailure.new("syntax_error") unless IDENT_RE.matches?(name)

      val_expr = parse_expr
      body_expr = parse_expr
      raise EvalFailure.new("syntax_error") if @pos >= @total || @tokens[@pos] != ")"

      @pos += 1
      return LetExpr.new(name, val_expr, body_expr)
    end

    if head == "call"
      raise EvalFailure.new("syntax_error") if @pos >= @total

      name = @tokens[@pos]
      @pos += 1
      raise EvalFailure.new("syntax_error") unless IDENT_RE.matches?(name)

      args = [] of Expr
      while @pos < @total && @tokens[@pos] != ")"
        args << parse_expr
      end
      raise EvalFailure.new("syntax_error") if @pos >= @total || @tokens[@pos] != ")"

      @pos += 1
      return CallExpr.new(name, args)
    end

    if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/"
      args = [] of Expr
      while @pos < @total && @tokens[@pos] != ")"
        args << parse_expr
      end
      raise EvalFailure.new("syntax_error") if @pos >= @total || @tokens[@pos] != ")"

      @pos += 1
      if head == "neg"
        raise EvalFailure.new("arity_mismatch") if args.size != 1

        return NegExpr.new(args[0])
      end
      raise EvalFailure.new("arity_mismatch") if args.size != 2

      return BinExpr.new(head, args[0], args[1])
    end

    raise EvalFailure.new("syntax_error")
  end
end

def evaluate(expr : Expr, env : Hash(String, Float64)) : Float64
  case expr
  when NumExpr
    expr.value
  when VarExpr
    val = env[expr.name]?
    raise EvalFailure.new("unbound_variable") if val.nil?

    val
  when NegExpr
    v = -evaluate(expr.inner, env)
    raise EvalFailure.new("division_by_zero") unless v.finite?

    v
  when BinExpr
    left = evaluate(expr.left, env)
    right = evaluate(expr.right, env)
    out = case expr.op
          when "+"
            left + right
          when "-"
            left - right
          when "*"
            left * right
          else
            raise EvalFailure.new("division_by_zero") if right == 0.0

            left / right
          end
    raise EvalFailure.new("division_by_zero") unless out.finite?

    out
  when LetExpr
    val = evaluate(expr.value, env)
    child_env = env.dup
    child_env[expr.name] = val
    evaluate(expr.body, child_env)
  when CallExpr
    expected = BUILTIN_ARITY[expr.name]?
    raise EvalFailure.new("unknown_function") if expected.nil?
    raise EvalFailure.new("arity_mismatch") if expr.args.size != expected

    vals = expr.args.map { |arg| evaluate(arg, env) }
    out = case expr.name
          when "abs"
            vals[0].abs
          when "min"
            vals[0] < vals[1] ? vals[0] : vals[1]
          when "max"
            vals[0] > vals[1] ? vals[0] : vals[1]
          when "pow"
            base = vals[0]
            exp = vals[1]
            raise EvalFailure.new("division_by_zero") if base == 0.0 && exp < 0.0
            raise EvalFailure.new("division_by_zero") if base < 0.0 && exp != exp.trunc

            base ** exp
          else
            lo_clamped = vals[0] > vals[1] ? vals[0] : vals[1]
            lo_clamped < vals[2] ? lo_clamped : vals[2]
          end
    raise EvalFailure.new("division_by_zero") unless out.finite?

    out
  else
    raise EvalFailure.new("syntax_error")
  end
end

if ARGV.size < 1
  STDERR.puts "Usage: main.cr <input_file>"
  exit 1
end

output = [] of String
env = Hash(String, Float64).new

File.each_line(ARGV[0]) do |raw|
  line = raw.strip
  next if line.empty? || line.starts_with?('#')

  begin
    val = evaluate(Parser.new(tokenize(line)).parse, env)
    normalized = val.abs < 1e-12 ? 0.0 : val
    formatted = sprintf("%.6f", normalized)
    formatted = "0.000000" if formatted == "-0.000000"
    output << "ok #{formatted}"
  rescue ex : EvalFailure
    output << "error #{ex.code}"
  rescue
    output << "error syntax_error"
  end
end

STDOUT.print(output.empty? ? "" : "#{output.join("\n")}\n")
