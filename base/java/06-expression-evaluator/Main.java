import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;

public class Main {
    private static final class EvalException extends RuntimeException {
        final String code;

        EvalException(String code) {
            super(code);
            this.code = code;
        }
    }

    private sealed interface Expr permits NumExpr, VarExpr, NegExpr, BinExpr, LetExpr, CallExpr {}
    private record NumExpr(double value) implements Expr {}
    private record VarExpr(String name) implements Expr {}
    private record NegExpr(Expr expr) implements Expr {}
    private record BinExpr(String op, Expr left, Expr right) implements Expr {}
    private record LetExpr(String name, Expr value, Expr body) implements Expr {}
    private record CallExpr(String name, List<Expr> args) implements Expr {}

    private static List<String> tokenize(String line) {
        List<String> tokens = new ArrayList<>();
        int i = 0;
        int len = line.length();
        while (i < len) {
            char ch = line.charAt(i);
            if (Character.isWhitespace(ch)) {
                i++;
                continue;
            }
            if (ch == '(' || ch == ')') {
                tokens.add(String.valueOf(ch));
                i++;
                continue;
            }
            int start = i;
            while (i < len && !Character.isWhitespace(line.charAt(i)) && line.charAt(i) != '(' && line.charAt(i) != ')') {
                i++;
            }
            tokens.add(line.substring(start, i));
        }
        return tokens;
    }

    private static boolean isIdent(String token) {
        if (token.isEmpty()) return false;
        char c0 = token.charAt(0);
        if (!((c0 >= 'A' && c0 <= 'Z') || (c0 >= 'a' && c0 <= 'z') || c0 == '_')) return false;
        for (int i = 1; i < token.length(); i++) {
            char c = token.charAt(i);
            if (!((c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_')) {
                return false;
            }
        }
        return true;
    }

    private static boolean isNumberToken(String token) {
        int len = token.length();
        if (len == 0) return false;
        int i = 0;
        if (token.charAt(i) == '-') {
            i++;
            if (i >= len) return false;
        }
        int intStart = i;
        while (i < len && token.charAt(i) >= '0' && token.charAt(i) <= '9') i++;
        if (i == intStart) return false;
        if (i == len) return true;
        if (token.charAt(i) != '.') return false;
        i++;
        int fracStart = i;
        while (i < len && token.charAt(i) >= '0' && token.charAt(i) <= '9') i++;
        return i > fracStart && i == len;
    }

    private static final class Parser {
        private final List<String> tokens;
        private int pos = 0;

        Parser(List<String> tokens) {
            this.tokens = tokens;
        }

        Expr parseLine() {
            Expr expr = parseExpr();
            if (pos != tokens.size()) throw new EvalException("syntax_error");
            return expr;
        }

        private Expr parseExpr() {
            if (pos >= tokens.size()) throw new EvalException("syntax_error");
            String tok = tokens.get(pos++);
            if (")".equals(tok)) throw new EvalException("syntax_error");
            if (!"(".equals(tok)) {
                if (isNumberToken(tok)) return new NumExpr(Double.parseDouble(tok));
                if (isIdent(tok)) return new VarExpr(tok);
                throw new EvalException("syntax_error");
            }

            if (pos >= tokens.size() || ")".equals(tokens.get(pos))) throw new EvalException("syntax_error");
            String head = tokens.get(pos++);

            if ("let".equals(head)) {
                if (pos >= tokens.size()) throw new EvalException("syntax_error");
                String name = tokens.get(pos++);
                if (!isIdent(name)) throw new EvalException("syntax_error");
                Expr valueExpr = parseExpr();
                Expr bodyExpr = parseExpr();
                if (pos >= tokens.size() || !")".equals(tokens.get(pos++))) throw new EvalException("syntax_error");
                return new LetExpr(name, valueExpr, bodyExpr);
            }

            if ("call".equals(head)) {
                if (pos >= tokens.size()) throw new EvalException("syntax_error");
                String name = tokens.get(pos++);
                if (!isIdent(name)) throw new EvalException("syntax_error");
                List<Expr> args = new ArrayList<>();
                while (pos < tokens.size() && !")".equals(tokens.get(pos))) {
                    args.add(parseExpr());
                }
                if (pos >= tokens.size() || !")".equals(tokens.get(pos++))) throw new EvalException("syntax_error");
                return new CallExpr(name, args);
            }

            if ("neg".equals(head) || "+".equals(head) || "-".equals(head) || "*".equals(head) || "/".equals(head)) {
                List<Expr> args = new ArrayList<>();
                while (pos < tokens.size() && !")".equals(tokens.get(pos))) {
                    args.add(parseExpr());
                }
                if (pos >= tokens.size() || !")".equals(tokens.get(pos++))) throw new EvalException("syntax_error");
                if ("neg".equals(head)) {
                    if (args.size() != 1) throw new EvalException("arity_mismatch");
                    return new NegExpr(args.get(0));
                }
                if (args.size() != 2) throw new EvalException("arity_mismatch");
                return new BinExpr(head, args.get(0), args.get(1));
            }

            throw new EvalException("syntax_error");
        }
    }

    private static double evalExpr(Expr expr, Map<String, Double> env) {
        if (expr instanceof NumExpr n) {
            return n.value();
        }
        if (expr instanceof VarExpr v) {
            Double val = env.get(v.name());
            if (val == null) throw new EvalException("unbound_variable");
            return val;
        }
        if (expr instanceof NegExpr neg) {
            return -evalExpr(neg.expr(), env);
        }
        if (expr instanceof BinExpr bin) {
            double l = evalExpr(bin.left(), env);
            double r = evalExpr(bin.right(), env);
            double out;
            switch (bin.op()) {
                case "+" -> out = l + r;
                case "-" -> out = l - r;
                case "*" -> out = l * r;
                case "/" -> {
                    if (r == 0.0) throw new EvalException("division_by_zero");
                    out = l / r;
                }
                default -> throw new EvalException("syntax_error");
            }
            if (!Double.isFinite(out)) throw new EvalException("division_by_zero");
            return out;
        }
        if (expr instanceof LetExpr letExpr) {
            double val = evalExpr(letExpr.value(), env);
            Map<String, Double> child = new HashMap<>(env);
            child.put(letExpr.name(), val);
            return evalExpr(letExpr.body(), child);
        }
        if (expr instanceof CallExpr call) {
            int expectedArity = switch (call.name()) {
                case "abs" -> 1;
                case "min", "max", "pow" -> 2;
                case "clamp" -> 3;
                default -> throw new EvalException("unknown_function");
            };
            if (call.args().size() != expectedArity) throw new EvalException("arity_mismatch");
            double[] vals = new double[call.args().size()];
            for (int i = 0; i < vals.length; i++) {
                vals[i] = evalExpr(call.args().get(i), env);
            }
            double out = switch (call.name()) {
                case "abs" -> Math.abs(vals[0]);
                case "min" -> Math.min(vals[0], vals[1]);
                case "max" -> Math.max(vals[0], vals[1]);
                case "pow" -> Math.pow(vals[0], vals[1]);
                case "clamp" -> Math.min(Math.max(vals[0], vals[1]), vals[2]);
                default -> throw new EvalException("unknown_function");
            };
            if (!Double.isFinite(out)) throw new EvalException("division_by_zero");
            return out;
        }
        throw new EvalException("syntax_error");
    }

    public static void main(String[] args) throws Exception {
        if (args.length < 1) {
            System.err.println("Usage: java Main <input_file>");
            System.exit(1);
        }

        List<String> lines = Files.readAllLines(Path.of(args[0]), StandardCharsets.UTF_8);
        StringBuilder sb = new StringBuilder();
        boolean first = true;

        for (String raw : lines) {
            String line = raw.trim();
            if (line.isEmpty() || line.startsWith("#")) continue;
            if (!first) sb.append('\n');
            first = false;
            try {
                Expr expr = new Parser(tokenize(line)).parseLine();
                double value = evalExpr(expr, Collections.emptyMap());
                double normalized = Math.abs(value) < 1e-12 ? 0.0 : value;
                sb.append("ok ").append(String.format(Locale.US, "%.6f", normalized));
            } catch (EvalException e) {
                sb.append("error ").append(e.code);
            } catch (Exception e) {
                sb.append("error syntax_error");
            }
        }

        System.out.println(sb.toString());
    }
}
