using System.Globalization;
using System.Text;

if (args.Length < 1)
{
    Console.Error.WriteLine("Usage: program <input_file>");
    return 1;
}

string[] lines = File.ReadAllLines(args[0], Encoding.UTF8);
var sb = new StringBuilder();
bool first = true;
var emptyEnv = new Dictionary<string, double>(StringComparer.Ordinal);

foreach (string raw in lines)
{
    string line = raw.Trim();
    if (line.Length == 0 || line[0] == '#') continue;
    if (!first) sb.Append('\n');
    first = false;
    try
    {
        Expr expr = new Parser(Tokenizer.Tokenize(line)).ParseLine();
        double val = Evaluator.Eval(expr, emptyEnv);
        double normalized = Math.Abs(val) < 1e-12 ? 0.0 : val;
        sb.Append("ok ").Append(normalized.ToString("F6", CultureInfo.InvariantCulture));
    }
    catch (EvalException ex)
    {
        sb.Append("error ").Append(ex.Code);
    }
    catch
    {
        sb.Append("error syntax_error");
    }
}

Console.WriteLine(sb.ToString());
return 0;

sealed class EvalException(string code) : Exception(code)
{
    public string Code { get; } = code;
}

abstract record Expr;
sealed record NumExpr(double Value) : Expr;
sealed record VarExpr(string Name) : Expr;
sealed record NegExpr(Expr Inner) : Expr;
sealed record BinExpr(string Op, Expr Left, Expr Right) : Expr;
sealed record LetExpr(string Name, Expr Value, Expr Body) : Expr;
sealed record CallExpr(string Name, List<Expr> Args) : Expr;

static class Tokenizer
{
    public static List<string> Tokenize(string line)
    {
        var tokens = new List<string>();
        int i = 0;
        int len = line.Length;
        while (i < len)
        {
            char ch = line[i];
            if (char.IsWhiteSpace(ch))
            {
                i++;
                continue;
            }
            if (ch == '(' || ch == ')')
            {
                tokens.Add(ch == '(' ? "(" : ")");
                i++;
                continue;
            }
            int start = i;
            while (i < len && !char.IsWhiteSpace(line[i]) && line[i] != '(' && line[i] != ')') i++;
            tokens.Add(line.Substring(start, i - start));
        }
        return tokens;
    }

    public static bool IsIdent(string token)
    {
        if (token.Length == 0) return false;
        char c0 = token[0];
        if (!((c0 >= 'A' && c0 <= 'Z') || (c0 >= 'a' && c0 <= 'z') || c0 == '_')) return false;
        for (int i = 1; i < token.Length; i++)
        {
            char c = token[i];
            if (!((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_'))
            {
                return false;
            }
        }
        return true;
    }

    public static bool IsNumberToken(string token)
    {
        int len = token.Length;
        if (len == 0) return false;
        int i = 0;
        if (token[i] == '-')
        {
            i++;
            if (i >= len) return false;
        }
        int intStart = i;
        while (i < len && token[i] >= '0' && token[i] <= '9') i++;
        if (i == intStart) return false;
        if (i == len) return true;
        if (token[i] != '.') return false;
        i++;
        int fracStart = i;
        while (i < len && token[i] >= '0' && token[i] <= '9') i++;
        return i > fracStart && i == len;
    }
}

sealed class Parser(List<string> tokens)
{
    private int _pos;

    public Expr ParseLine()
    {
        Expr expr = ParseExpr();
        if (_pos != tokens.Count) throw new EvalException("syntax_error");
        return expr;
    }

    private Expr ParseExpr()
    {
        if (_pos >= tokens.Count) throw new EvalException("syntax_error");
        string tok = tokens[_pos++];
        if (tok == ")") throw new EvalException("syntax_error");
        if (tok != "(")
        {
            if (Tokenizer.IsNumberToken(tok)) return new NumExpr(double.Parse(tok, CultureInfo.InvariantCulture));
            if (Tokenizer.IsIdent(tok)) return new VarExpr(tok);
            throw new EvalException("syntax_error");
        }

        if (_pos >= tokens.Count || tokens[_pos] == ")") throw new EvalException("syntax_error");
        string head = tokens[_pos++];

        if (head == "let")
        {
            if (_pos >= tokens.Count) throw new EvalException("syntax_error");
            string name = tokens[_pos++];
            if (!Tokenizer.IsIdent(name)) throw new EvalException("syntax_error");
            Expr valueExpr = ParseExpr();
            Expr bodyExpr = ParseExpr();
            if (_pos >= tokens.Count || tokens[_pos++] != ")") throw new EvalException("syntax_error");
            return new LetExpr(name, valueExpr, bodyExpr);
        }

        if (head == "call")
        {
            if (_pos >= tokens.Count) throw new EvalException("syntax_error");
            string name = tokens[_pos++];
            if (!Tokenizer.IsIdent(name)) throw new EvalException("syntax_error");
            var args = new List<Expr>();
            while (_pos < tokens.Count && tokens[_pos] != ")") args.Add(ParseExpr());
            if (_pos >= tokens.Count || tokens[_pos++] != ")") throw new EvalException("syntax_error");
            return new CallExpr(name, args);
        }

        if (head is "neg" or "+" or "-" or "*" or "/")
        {
            var args = new List<Expr>();
            while (_pos < tokens.Count && tokens[_pos] != ")") args.Add(ParseExpr());
            if (_pos >= tokens.Count || tokens[_pos++] != ")") throw new EvalException("syntax_error");
            if (head == "neg")
            {
                if (args.Count != 1) throw new EvalException("arity_mismatch");
                return new NegExpr(args[0]);
            }
            if (args.Count != 2) throw new EvalException("arity_mismatch");
            return new BinExpr(head, args[0], args[1]);
        }

        throw new EvalException("syntax_error");
    }
}

static class Evaluator
{
    public static double Eval(Expr expr, Dictionary<string, double> env)
    {
        switch (expr)
        {
            case NumExpr n:
                return n.Value;
            case VarExpr v:
                if (!env.TryGetValue(v.Name, out double found)) throw new EvalException("unbound_variable");
                return found;
            case NegExpr neg:
                return -Eval(neg.Inner, env);
            case BinExpr bin:
            {
                double l = Eval(bin.Left, env);
                double r = Eval(bin.Right, env);
                double res = bin.Op switch
                {
                    "+" => l + r,
                    "-" => l - r,
                    "*" => l * r,
                    "/" => r == 0.0 ? throw new EvalException("division_by_zero") : l / r,
                    _ => throw new EvalException("syntax_error"),
                };
                if (!double.IsFinite(res)) throw new EvalException("division_by_zero");
                return res;
            }
            case LetExpr letExpr:
            {
                double value = Eval(letExpr.Value, env);
                var child = new Dictionary<string, double>(env, StringComparer.Ordinal)
                {
                    [letExpr.Name] = value,
                };
                return Eval(letExpr.Body, child);
            }
            case CallExpr call:
            {
                int expectedArity = call.Name switch
                {
                    "abs" => 1,
                    "min" or "max" or "pow" => 2,
                    "clamp" => 3,
                    _ => throw new EvalException("unknown_function"),
                };
                if (call.Args.Count != expectedArity) throw new EvalException("arity_mismatch");
                var vals = new double[call.Args.Count];
                for (int i = 0; i < vals.Length; i++) vals[i] = Eval(call.Args[i], env);
                double res = call.Name switch
                {
                    "abs" => Math.Abs(vals[0]),
                    "min" => Math.Min(vals[0], vals[1]),
                    "max" => Math.Max(vals[0], vals[1]),
                    "pow" => Math.Pow(vals[0], vals[1]),
                    "clamp" => Math.Min(Math.Max(vals[0], vals[1]), vals[2]),
                    _ => throw new EvalException("unknown_function"),
                };
                if (!double.IsFinite(res)) throw new EvalException("division_by_zero");
                return res;
            }
            default:
                throw new EvalException("syntax_error");
        }
    }
}
