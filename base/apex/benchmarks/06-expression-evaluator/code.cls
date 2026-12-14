// S-expression evaluator in Salesforce Apex
public with sharing class CodeworkExpressionEvaluator {
    public class EvalException extends Exception {
        public String kind;

        public EvalException(String errorKind) {
            this.kind = errorKind;
            this.setMessage(errorKind);
        }
    }

    public abstract class ExprNode {}

    public class NumberNode extends ExprNode {
        public Double value;
        public NumberNode(Double value) { this.value = value; }
    }

    public class VarNode extends ExprNode {
        public String name;
        public VarNode(String name) { this.name = name; }
    }

    public class NegNode extends ExprNode {
        public ExprNode innerExpr;
        public NegNode(ExprNode innerExpr) { this.innerExpr = innerExpr; }
    }

    public class BinaryNode extends ExprNode {
        public String op;
        public ExprNode leftExpr;
        public ExprNode rightExpr;
        public BinaryNode(String op, ExprNode leftExpr, ExprNode rightExpr) {
            this.op = op;
            this.leftExpr = leftExpr;
            this.rightExpr = rightExpr;
        }
    }

    public class LetNode extends ExprNode {
        public String name;
        public ExprNode valueExpr;
        public ExprNode bodyExpr;
        public LetNode(String name, ExprNode valueExpr, ExprNode bodyExpr) {
            this.name = name;
            this.valueExpr = valueExpr;
            this.bodyExpr = bodyExpr;
        }
    }

    public class CallNode extends ExprNode {
        public String name;
        public List<ExprNode> arguments;
        public CallNode(String name, List<ExprNode> arguments) {
            this.name = name;
            this.arguments = arguments;
        }
    }

    private class Parser {
        private List<String> tokens;
        public Integer position = 0;

        public Parser(List<String> tokens) {
            this.tokens = tokens;
        }

        public ExprNode parseExpr() {
            if (position >= tokens.size()) {
                throw new EvalException('syntax_error');
            }
            String token = tokens[position++];
            if (token == ')') {
                throw new EvalException('syntax_error');
            }
            if (token != '(') {
                if (isNumberToken(token)) {
                    try {
                        return new NumberNode(Double.valueOf(token));
                    } catch (Exception e) {
                        throw new EvalException('syntax_error');
                    }
                }
                if (isIdentifier(token)) {
                    return new VarNode(token);
                }
                throw new EvalException('syntax_error');
            }

            if (position >= tokens.size() || tokens[position] == ')') {
                throw new EvalException('syntax_error');
            }
            String head = tokens[position++];

            if (head == 'let') {
                if (position >= tokens.size()) {
                    throw new EvalException('syntax_error');
                }
                String ident = tokens[position++];
                if (!isIdentifier(ident)) {
                    throw new EvalException('syntax_error');
                }
                ExprNode valueExpr = parseExpr();
                ExprNode bodyExpr = parseExpr();
                if (position >= tokens.size() || tokens[position] != ')') {
                    throw new EvalException('syntax_error');
                }
                position++;
                return new LetNode(ident, valueExpr, bodyExpr);
            }

            if (head == 'call') {
                if (position >= tokens.size()) {
                    throw new EvalException('syntax_error');
                }
                String fnName = tokens[position++];
                if (!isIdentifier(fnName)) {
                    throw new EvalException('syntax_error');
                }
                List<ExprNode> args = new List<ExprNode>();
                while (position < tokens.size() && tokens[position] != ')') {
                    args.add(parseExpr());
                }
                if (position >= tokens.size() || tokens[position] != ')') {
                    throw new EvalException('syntax_error');
                }
                position++;
                return new CallNode(fnName, args);
            }

            if (head == 'neg' || head == '+' || head == '-' || head == '*' || head == '/') {
                List<ExprNode> args = new List<ExprNode>();
                while (position < tokens.size() && tokens[position] != ')') {
                    args.add(parseExpr());
                }
                if (position >= tokens.size() || tokens[position] != ')') {
                    throw new EvalException('syntax_error');
                }
                position++;
                if (head == 'neg') {
                    if (args.size() != 1) {
                        throw new EvalException('arity_mismatch');
                    }
                    return new NegNode(args[0]);
                }
                if (args.size() != 2) {
                    throw new EvalException('arity_mismatch');
                }
                return new BinaryNode(head, args[0], args[1]);
            }

            throw new EvalException('syntax_error');
        }
    }

    private static Boolean isFinite(Double value) {
        return value != null && (value - value) == 0.0;
    }

    private static Boolean isDigits(String text) {
        if (String.isEmpty(text)) return false;
        for (Integer i = 0; i < text.length(); i++) {
            Integer c = text.charAt(i);
            if (c < 48 || c > 57) return false;
        }
        return true;
    }

    private static Boolean isNumberToken(String token) {
        if (String.isEmpty(token)) return false;
        String body = token.startsWith('-') ? token.substring(1) : token;
        Integer dotIndex = body.indexOf('.');
        if (dotIndex < 0) return isDigits(body);
        String whole = body.substring(0, dotIndex);
        String frac = body.substring(dotIndex + 1);
        if (frac.indexOf('.') >= 0) return false;
        return isDigits(whole) && isDigits(frac);
    }

    private static Boolean isIdentifier(String token) {
        if (String.isEmpty(token)) return false;
        Integer c0 = token.charAt(0);
        if (!((c0 >= 65 && c0 <= 90) || (c0 >= 97 && c0 <= 122) || c0 == 95)) return false;
        for (Integer i = 1; i < token.length(); i++) {
            Integer c = token.charAt(i);
            if (!((c >= 65 && c <= 90) || (c >= 97 && c <= 122) || (c >= 48 && c <= 57) || c == 95)) {
                return false;
            }
        }
        return true;
    }

    private static List<String> tokenize(String line) {
        List<String> tokens = new List<String>();
        Integer i = 0;
        Integer n = line.length();
        while (i < n) {
            Integer ch = line.charAt(i);
            if (ch == 32 || ch == 9 || ch == 13 || ch == 10) {
                i++;
            } else if (ch == 40 || ch == 41) {
                tokens.add(line.substring(i, i + 1));
                i++;
            } else {
                Integer startPos = i;
                while (i < n) {
                    Integer cur = line.charAt(i);
                    if (cur == 32 || cur == 9 || cur == 13 || cur == 10 || cur == 40 || cur == 41) break;
                    i++;
                }
                tokens.add(line.substring(startPos, i));
            }
        }
        return tokens;
    }

    private static Double evaluate(ExprNode node, Map<String, Double> env) {
        if (node instanceof NumberNode) {
            return ((NumberNode) node).value;
        }
        if (node instanceof VarNode) {
            String name = ((VarNode) node).name;
            if (!env.containsKey(name)) {
                throw new EvalException('unbound_variable');
            }
            return env.get(name);
        }
        if (node instanceof NegNode) {
            return -evaluate(((NegNode) node).innerExpr, env);
        }
        if (node instanceof BinaryNode) {
            BinaryNode bin = (BinaryNode) node;
            Double lhs = evaluate(bin.leftExpr, env);
            Double rhs = evaluate(bin.rightExpr, env);
            Double output;
            if (bin.op == '+') {
                output = lhs + rhs;
            } else if (bin.op == '-') {
                output = lhs - rhs;
            } else if (bin.op == '*') {
                output = lhs * rhs;
            } else if (bin.op == '/') {
                if (rhs == 0.0) throw new EvalException('division_by_zero');
                output = lhs / rhs;
            } else {
                throw new EvalException('syntax_error');
            }
            if (!isFinite(output)) throw new EvalException('division_by_zero');
            return output;
        }
        if (node instanceof LetNode) {
            LetNode letNode = (LetNode) node;
            Double bound = evaluate(letNode.valueExpr, env);
            Map<String, Double> childEnv = env.clone();
            childEnv.put(letNode.name, bound);
            return evaluate(letNode.bodyExpr, childEnv);
        }
        if (node instanceof CallNode) {
            CallNode callNode = (CallNode) node;
            Integer expected;
            if (callNode.name == 'abs') {
                expected = 1;
            } else if (callNode.name == 'min' || callNode.name == 'max' || callNode.name == 'pow') {
                expected = 2;
            } else if (callNode.name == 'clamp') {
                expected = 3;
            } else {
                throw new EvalException('unknown_function');
            }
            if (callNode.arguments.size() != expected) {
                throw new EvalException('arity_mismatch');
            }
            List<Double> values = new List<Double>();
            for (ExprNode arg : callNode.arguments) {
                values.add(evaluate(arg, env));
            }
            Double output;
            if (callNode.name == 'abs') {
                output = Math.abs(values[0]);
            } else if (callNode.name == 'min') {
                output = Math.min(values[0], values[1]);
            } else if (callNode.name == 'max') {
                output = Math.max(values[0], values[1]);
            } else if (callNode.name == 'pow') {
                if ((values[0] == 0.0 && values[1] < 0.0) || (values[0] < 0.0 && values[1] != Math.floor(values[1]))) {
                    throw new EvalException('division_by_zero');
                }
                output = Math.pow(values[0], values[1]);
            } else {
                output = Math.min(Math.max(values[0], values[1]), values[2]);
            }
            if (!isFinite(output)) throw new EvalException('division_by_zero');
            return output;
        }
        throw new EvalException('syntax_error');
    }

    private static String formatFixed6(Double value) {
        Double clean = Math.abs(value) < 1e-12 ? 0.0 : value;
        String text = Decimal.valueOf(clean).setScale(6, RoundingMode.HALF_UP).toPlainString();
        return text == '-0.000000' ? '0.000000' : text;
    }

    public static List<String> evaluateLines(String content) {
        List<String> results = new List<String>();
        Map<String, Double> emptyEnv = new Map<String, Double>();
        if (content == null) return results;

        for (String rawLine : content.split('\\r?\\n')) {
            String line = rawLine.trim();
            if (line.length() == 0 || line.startsWith('#')) continue;
            try {
                List<String> tokens = tokenize(line);
                Parser parser = new Parser(tokens);
                ExprNode ast = parser.parseExpr();
                if (parser.position != tokens.size()) {
                    throw new EvalException('syntax_error');
                }
                Double val = evaluate(ast, emptyEnv);
                results.add('ok ' + formatFixed6(val));
            } catch (EvalException ex) {
                results.add('error ' + ex.kind);
            }
        }
        return results;
    }
}
