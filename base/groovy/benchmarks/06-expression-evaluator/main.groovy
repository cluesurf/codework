import groovy.transform.CompileStatic
import java.nio.charset.StandardCharsets
import java.nio.file.Files
import java.nio.file.Paths
import java.util.regex.Pattern

@CompileStatic
class EvalException extends RuntimeException {
    final String code

    EvalException(String code) {
        super(code)
        this.code = code
    }
}

@CompileStatic
abstract class Expr {}

@CompileStatic
class NumExpr extends Expr {
    final double value
    NumExpr(double value) { this.value = value }
}

@CompileStatic
class VarExpr extends Expr {
    final String name
    VarExpr(String name) { this.name = name }
}

@CompileStatic
class NegExpr extends Expr {
    final Expr expr
    NegExpr(Expr expr) { this.expr = expr }
}

@CompileStatic
class BinExpr extends Expr {
    final String op
    final Expr left
    final Expr right
    BinExpr(String op, Expr left, Expr right) {
        this.op = op
        this.left = left
        this.right = right
    }
}

@CompileStatic
class LetExpr extends Expr {
    final String name
    final Expr value
    final Expr body
    LetExpr(String name, Expr value, Expr body) {
        this.name = name
        this.value = value
        this.body = body
    }
}

@CompileStatic
class CallExpr extends Expr {
    final String name
    final List<Expr> args
    CallExpr(String name, List<Expr> args) {
        this.name = name
        this.args = args
    }
}

@CompileStatic
class SexpParser {
    private static final Pattern IDENT_PATTERN = Pattern.compile("^[A-Za-z_][A-Za-z0-9_]*\$")
    private static final Pattern NUMBER_PATTERN = Pattern.compile("^-?\\d+(?:\\.\\d+)?\$")

    private final List<String> tokens
    private int pos = 0

    SexpParser(List<String> tokens) {
        this.tokens = tokens
    }

    static List<String> tokenize(String line) {
        List<String> out = new ArrayList<>()
        int i = 0
        int len = line.length()
        while (i < len) {
            char ch = line.charAt(i)
            if (Character.isWhitespace(ch)) {
                i++
                continue
            }
            if (ch == ('(' as char) || ch == (')' as char)) {
                out.add(String.valueOf(ch))
                i++
                continue
            }
            int j = i
            while (j < len) {
                char c = line.charAt(j)
                if (Character.isWhitespace(c) || c == ('(' as char) || c == (')' as char)) {
                    break
                }
                j++
            }
            out.add(line.substring(i, j))
            i = j
        }
        return out
    }

    Expr parse() {
        Expr expr = parseExpr()
        if (pos != tokens.size()) {
            throw new EvalException("syntax_error")
        }
        return expr
    }

    private Expr parseExpr() {
        if (pos >= tokens.size()) {
            throw new EvalException("syntax_error")
        }
        String tok = tokens.get(pos++)
        if (tok == ")") {
            throw new EvalException("syntax_error")
        }
        if (tok != "(") {
            if (NUMBER_PATTERN.matcher(tok).matches()) {
                return new NumExpr(Double.parseDouble(tok))
            }
            if (IDENT_PATTERN.matcher(tok).matches()) {
                return new VarExpr(tok)
            }
            throw new EvalException("syntax_error")
        }

        if (pos >= tokens.size() || tokens.get(pos) == ")") {
            throw new EvalException("syntax_error")
        }
        String head = tokens.get(pos++)

        if (head == "let") {
            if (pos >= tokens.size()) {
                throw new EvalException("syntax_error")
            }
            String name = tokens.get(pos++)
            if (!IDENT_PATTERN.matcher(name).matches()) {
                throw new EvalException("syntax_error")
            }
            Expr value = parseExpr()
            Expr body = parseExpr()
            if (pos >= tokens.size() || tokens.get(pos++) != ")") {
                throw new EvalException("syntax_error")
            }
            return new LetExpr(name, value, body)
        }

        if (head == "call") {
            if (pos >= tokens.size()) {
                throw new EvalException("syntax_error")
            }
            String name = tokens.get(pos++)
            if (!IDENT_PATTERN.matcher(name).matches()) {
                throw new EvalException("syntax_error")
            }
            List<Expr> callArgs = new ArrayList<>()
            while (pos < tokens.size() && tokens.get(pos) != ")") {
                callArgs.add(parseExpr())
            }
            if (pos >= tokens.size() || tokens.get(pos++) != ")") {
                throw new EvalException("syntax_error")
            }
            return new CallExpr(name, callArgs)
        }

        if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
            List<Expr> opArgs = new ArrayList<>()
            while (pos < tokens.size() && tokens.get(pos) != ")") {
                opArgs.add(parseExpr())
            }
            if (pos >= tokens.size() || tokens.get(pos++) != ")") {
                throw new EvalException("syntax_error")
            }
            if (head == "neg") {
                if (opArgs.size() != 1) {
                    throw new EvalException("arity_mismatch")
                }
                return new NegExpr(opArgs.get(0))
            }
            if (opArgs.size() != 2) {
                throw new EvalException("arity_mismatch")
            }
            return new BinExpr(head, opArgs.get(0), opArgs.get(1))
        }

        throw new EvalException("syntax_error")
    }
}

@CompileStatic
double evaluateExpr(Expr expr, Map<String, Double> env) {
    if (expr instanceof NumExpr) {
        return ((NumExpr) expr).value
    }
    if (expr instanceof VarExpr) {
        String name = ((VarExpr) expr).name
        Double val = env.get(name)
        if (val == null) {
            throw new EvalException("unbound_variable")
        }
        return val.doubleValue()
    }
    if (expr instanceof NegExpr) {
        return -evaluateExpr(((NegExpr) expr).expr, env)
    }
    if (expr instanceof BinExpr) {
        BinExpr bin = (BinExpr) expr
        double left = evaluateExpr(bin.left, env)
        double right = evaluateExpr(bin.right, env)
        double out
        if (bin.op == "+") {
            out = left + right
        } else if (bin.op == "-") {
            out = left - right
        } else if (bin.op == "*") {
            out = left * right
        } else {
            if (right == 0.0d) {
                throw new EvalException("division_by_zero")
            }
            out = left / right
        }
        if (Double.isNaN(out) || Double.isInfinite(out)) {
            throw new EvalException("division_by_zero")
        }
        return out
    }
    if (expr instanceof LetExpr) {
        LetExpr letExpr = (LetExpr) expr
        double val = evaluateExpr(letExpr.value, env)
        Map<String, Double> child = new HashMap<>(env)
        child.put(letExpr.name, Double.valueOf(val))
        return evaluateExpr(letExpr.body, child)
    }
    if (expr instanceof CallExpr) {
        CallExpr call = (CallExpr) expr
        int expected
        if (call.name == "abs") {
            expected = 1
        } else if (call.name == "min" || call.name == "max" || call.name == "pow") {
            expected = 2
        } else if (call.name == "clamp") {
            expected = 3
        } else {
            throw new EvalException("unknown_function")
        }
        if (call.args.size() != expected) {
            throw new EvalException("arity_mismatch")
        }
        double[] vals = new double[expected]
        for (int i = 0; i < expected; i++) {
            vals[i] = evaluateExpr(call.args.get(i), env)
        }
        double out
        if (call.name == "abs") {
            out = Math.abs(vals[0])
        } else if (call.name == "min") {
            out = Math.min(vals[0], vals[1])
        } else if (call.name == "max") {
            out = Math.max(vals[0], vals[1])
        } else if (call.name == "pow") {
            out = Math.pow(vals[0], vals[1])
        } else {
            out = Math.min(Math.max(vals[0], vals[1]), vals[2])
        }
        if (Double.isNaN(out) || Double.isInfinite(out)) {
            throw new EvalException("division_by_zero")
        }
        return out
    }
    throw new EvalException("syntax_error")
}

@CompileStatic
void runEvaluator(String filePath) {
    List<String> rawLines = Files.readAllLines(Paths.get(filePath), StandardCharsets.UTF_8)
    Map<String, Double> rootEnv = Collections.emptyMap()
    StringBuilder sb = new StringBuilder()

    for (String raw : rawLines) {
        String line = raw.trim()
        if (line.isEmpty() || line.startsWith("#")) {
            continue
        }
        try {
            Expr expr = new SexpParser(SexpParser.tokenize(line)).parse()
            double val = evaluateExpr(expr, rootEnv)
            double normalized = Math.abs(val) < 1e-12d ? 0.0d : val
            sb.append(String.format(Locale.ROOT, "ok %.6f%n", normalized))
        } catch (EvalException err) {
            sb.append("error ").append(err.code).append('\n')
        } catch (Exception ignored) {
            sb.append("error syntax_error\n")
        }
    }

    print sb.toString()
}

if (args.length < 1) {
    System.err.println "Usage: main.groovy <input_file>"
    System.exit(1)
}

runEvaluator(args[0])
