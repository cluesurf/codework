IDENT_RE = /\A[A-Za-z_][A-Za-z0-9_]*\z/.freeze
NUMBER_RE = /\A-?\d+(?:\.\d+)?\z/.freeze
BUILTIN_ARITY = {
  'abs' => 1,
  'min' => 2,
  'max' => 2,
  'pow' => 2,
  'clamp' => 3
}.freeze

class EvalFailure < StandardError
  attr_reader :code

  def initialize(code)
    super(code)
    @code = code
  end
end

def tokenize(line)
  tokens = []
  index = 0
  length = line.length
  while index < length
    ch = line[index]
    if ch =~ /\s/
      index += 1
      next
    end
    if ch == '(' || ch == ')'
      tokens << ch
      index += 1
      next
    end
    last = index
    while last < length && line[last] !~ /\s/ && line[last] != '(' && line[last] != ')'
      last += 1
    end
    tokens << line[index...last]
    index = last
  end
  tokens
end

class Parser
  def initialize(tokens)
    @tokens = tokens
    @pos = 0
    @total = tokens.length
  end

  def parse
    expr = parse_expr
    raise EvalFailure, 'syntax_error' if @pos != @total

    expr
  end

  private

  def parse_expr
    raise EvalFailure, 'syntax_error' if @pos >= @total

    tok = @tokens[@pos]
    @pos += 1
    raise EvalFailure, 'syntax_error' if tok == ')'

    if tok != '('
      return [:num, tok.to_f] if NUMBER_RE.match?(tok)
      return [:var, tok] if IDENT_RE.match?(tok)

      raise EvalFailure, 'syntax_error'
    end

    raise EvalFailure, 'syntax_error' if @pos >= @total || @tokens[@pos] == ')'

    head = @tokens[@pos]
    @pos += 1

    if head == 'let'
      raise EvalFailure, 'syntax_error' if @pos >= @total

      name = @tokens[@pos]
      @pos += 1
      raise EvalFailure, 'syntax_error' unless IDENT_RE.match?(name)

      val_expr = parse_expr
      body_expr = parse_expr
      raise EvalFailure, 'syntax_error' if @pos >= @total || @tokens[@pos] != ')'

      @pos += 1
      return [:let, name, val_expr, body_expr]
    end

    if head == 'call'
      raise EvalFailure, 'syntax_error' if @pos >= @total

      name = @tokens[@pos]
      @pos += 1
      raise EvalFailure, 'syntax_error' unless IDENT_RE.match?(name)

      args = []
      args << parse_expr while @pos < @total && @tokens[@pos] != ')'
      raise EvalFailure, 'syntax_error' if @pos >= @total || @tokens[@pos] != ')'

      @pos += 1
      return [:call, name, args]
    end

    if %w[neg + - * /].include?(head)
      args = []
      args << parse_expr while @pos < @total && @tokens[@pos] != ')'
      raise EvalFailure, 'syntax_error' if @pos >= @total || @tokens[@pos] != ')'

      @pos += 1
      if head == 'neg'
        raise EvalFailure, 'arity_mismatch' if args.length != 1

        return [:neg, args[0]]
      end
      raise EvalFailure, 'arity_mismatch' if args.length != 2

      return [:bin, head, args[0], args[1]]
    end

    raise EvalFailure, 'syntax_error'
  end
end

def evaluate(expr, env)
  kind = expr[0]
  case kind
  when :num
    expr[1]
  when :var
    name = expr[1]
    raise EvalFailure, 'unbound_variable' unless env.key?(name)

    env[name]
  when :neg
    -evaluate(expr[1], env)
  when :bin
    op = expr[1]
    left = evaluate(expr[2], env)
    right = evaluate(expr[3], env)
    out =
      case op
      when '+'
        left + right
      when '-'
        left - right
      when '*'
        left * right
      else
        raise EvalFailure, 'division_by_zero' if right == 0.0

        left / right
      end
    raise EvalFailure, 'division_by_zero' unless out.is_a?(Float) && out.finite?

    out
  when :let
    name = expr[1]
    val = evaluate(expr[2], env)
    child_env = env.dup
    child_env[name] = val
    evaluate(expr[3], child_env)
  when :call
    name = expr[1]
    args = expr[2]
    expected = BUILTIN_ARITY[name]
    raise EvalFailure, 'unknown_function' if expected.nil?
    raise EvalFailure, 'arity_mismatch' if args.length != expected

    vals = args.map { |arg| evaluate(arg, env) }
    begin
      out =
        case name
        when 'abs'
          vals[0].abs
        when 'min'
          vals[0] < vals[1] ? vals[0] : vals[1]
        when 'max'
          vals[0] > vals[1] ? vals[0] : vals[1]
        when 'pow'
          base = vals[0]
          exp = vals[1]
          raise EvalFailure, 'division_by_zero' if base == 0.0 && exp < 0.0
          raise EvalFailure, 'division_by_zero' if base < 0.0 && exp != exp.truncate

          base**exp
        else
          lo_clamped = vals[0] > vals[1] ? vals[0] : vals[1]
          lo_clamped < vals[2] ? lo_clamped : vals[2]
        end
    rescue ZeroDivisionError, Math::DomainError, RangeError
      raise EvalFailure, 'division_by_zero'
    end
    raise EvalFailure, 'division_by_zero' unless out.is_a?(Numeric) && !out.is_a?(Complex) && out.to_f.finite?

    out.to_f
  else
    raise EvalFailure, 'syntax_error'
  end
end

if ARGV.length < 1
  warn 'Usage: main.rb <input_file>'
  exit 1
end

raw_lines = File.read(ARGV[0], encoding: 'UTF-8').split(/\r?\n/)
output = []
raw_lines.each do |raw|
  line = raw.strip
  next if line.empty? || line.start_with?('#')

  begin
    val = evaluate(Parser.new(tokenize(line)).parse, {})
    normalized = val.abs < 1e-12 ? 0.0 : val
    output << format('ok %.6f', normalized)
  rescue EvalFailure => e
    output << "error #{e.code}"
  rescue StandardError
    output << 'error syntax_error'
  end
end

$stdout.write(output.empty? ? '' : "#{output.join("\n")}\n")
