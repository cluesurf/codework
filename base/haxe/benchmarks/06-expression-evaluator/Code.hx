class EvalError extends haxe.Exception {
    public var code:String;

    public function new(code:String) {
        super(code);
        this.code = code;
    }
}

enum Expr {
    ENumber(value:Float);
    EVariable(name:String);
    ENegate(inner:Expr);
    EBinary(operation:String, left:Expr, right:Expr);
    ELet(name:String, value:Expr, body:Expr);
    ECall(name:String, arguments:Array<Expr>);
}

class Parser {
    var tokens:Array<String>;
    var position:Int = 0;

    public function new(tokens:Array<String>) {
        this.tokens = tokens;
    }

    public function parseLine():Expr {
        var expression = parseExpr();
        if (position != tokens.length) {
            throw new EvalError("syntax_error");
        }
        return expression;
    }

    function parseExpr():Expr {
        if (position >= tokens.length) {
            throw new EvalError("syntax_error");
        }
        var token = tokens[position++];
        if (token == ")") {
            throw new EvalError("syntax_error");
        }
        if (token != "(") {
            if (Code.isNumberToken(token)) {
                return ENumber(Std.parseFloat(token));
            }
            if (Code.isIdentifier(token)) {
                return EVariable(token);
            }
            throw new EvalError("syntax_error");
        }

        if (position >= tokens.length || tokens[position] == ")") {
            throw new EvalError("syntax_error");
        }
        var head = tokens[position++];

        if (head == "let") {
            if (position >= tokens.length) {
                throw new EvalError("syntax_error");
            }
            var name = tokens[position++];
            if (!Code.isIdentifier(name)) {
                throw new EvalError("syntax_error");
            }
            var valueExpression = parseExpr();
            var bodyExpression = parseExpr();
            if (position >= tokens.length || tokens[position++] != ")") {
                throw new EvalError("syntax_error");
            }
            return ELet(name, valueExpression, bodyExpression);
        }

        if (head == "call") {
            if (position >= tokens.length) {
                throw new EvalError("syntax_error");
            }
            var name = tokens[position++];
            if (!Code.isIdentifier(name)) {
                throw new EvalError("syntax_error");
            }
            var arguments:Array<Expr> = [];
            while (position < tokens.length && tokens[position] != ")") {
                arguments.push(parseExpr());
            }
            if (position >= tokens.length || tokens[position++] != ")") {
                throw new EvalError("syntax_error");
            }
            return ECall(name, arguments);
        }

        if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
            var arguments:Array<Expr> = [];
            while (position < tokens.length && tokens[position] != ")") {
                arguments.push(parseExpr());
            }
            if (position >= tokens.length || tokens[position++] != ")") {
                throw new EvalError("syntax_error");
            }
            if (head == "neg") {
                if (arguments.length != 1) {
                    throw new EvalError("arity_mismatch");
                }
                return ENegate(arguments[0]);
            }
            if (arguments.length != 2) {
                throw new EvalError("arity_mismatch");
            }
            return EBinary(head, arguments[0], arguments[1]);
        }

        throw new EvalError("syntax_error");
    }
}

class Code {
    static function isWhitespaceCode(code:Int):Bool {
        return code == 32 || code == 9 || code == 10 || code == 13 || code == 11 || code == 12;
    }

    public static function tokenize(line:String):Array<String> {
        var tokens:Array<String> = [];
        var index = 0;
        var totalLength = line.length;
        while (index < totalLength) {
            var code = StringTools.fastCodeAt(line, index);
            if (isWhitespaceCode(code)) {
                index++;
                continue;
            }
            if (code == 40 || code == 41) {
                tokens.push(line.substr(index, 1));
                index++;
                continue;
            }
            var start = index;
            while (index < totalLength) {
                var current = StringTools.fastCodeAt(line, index);
                if (isWhitespaceCode(current) || current == 40 || current == 41) {
                    break;
                }
                index++;
            }
            tokens.push(line.substr(start, index - start));
        }
        return tokens;
    }

    public static function isIdentifier(token:String):Bool {
        var totalLength = token.length;
        if (totalLength == 0) {
            return false;
        }
        var first = StringTools.fastCodeAt(token, 0);
        var validFirst = (first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first == 95;
        if (!validFirst) {
            return false;
        }
        for (index in 1...totalLength) {
            var code = StringTools.fastCodeAt(token, index);
            var valid = (code >= 65 && code <= 90)
                || (code >= 97 && code <= 122)
                || (code >= 48 && code <= 57)
                || code == 95;
            if (!valid) {
                return false;
            }
        }
        return true;
    }

    public static function isNumberToken(token:String):Bool {
        var totalLength = token.length;
        if (totalLength == 0) {
            return false;
        }
        var index = 0;
        if (StringTools.fastCodeAt(token, index) == 45) {
            index++;
            if (index >= totalLength) {
                return false;
            }
        }
        var integerStart = index;
        while (index < totalLength) {
            var code = StringTools.fastCodeAt(token, index);
            if (code < 48 || code > 57) {
                break;
            }
            index++;
        }
        if (index == integerStart) {
            return false;
        }
        if (index == totalLength) {
            return true;
        }
        if (StringTools.fastCodeAt(token, index) != 46) {
            return false;
        }
        index++;
        var fractionStart = index;
        while (index < totalLength) {
            var code = StringTools.fastCodeAt(token, index);
            if (code < 48 || code > 57) {
                break;
            }
            index++;
        }
        return index > fractionStart && index == totalLength;
    }

    static function formatFixed(value:Float, decimals:Int):String {
        var normalized = Math.abs(value) < 1e-12 ? 0.0 : value;
        var negative = normalized < 0.0;
        var magnitude = negative ? -normalized : normalized;
        var scale = Math.pow(10.0, decimals);
        var whole = Math.ffloor(magnitude);
        var fraction = Math.ffloor((magnitude - whole) * scale + 0.5);
        if (fraction >= scale) {
            whole += 1.0;
            fraction -= scale;
        }
        if (whole == 0.0 && fraction == 0.0) {
            negative = false;
        }

        var wholeText = "";
        if (whole == 0.0) {
            wholeText = "0";
        } else {
            var remaining = whole;
            while (remaining > 0.0) {
                var next = Math.ffloor(remaining / 10.0);
                var digit = Std.int(remaining - next * 10.0);
                wholeText = Std.string(digit) + wholeText;
                remaining = next;
            }
        }

        var fractionText = StringTools.lpad(Std.string(Std.int(fraction)), "0", decimals);
        return (negative ? "-" : "") + wholeText + "." + fractionText;
    }

    static function evaluateExpr(expression:Expr, environment:Map<String, Float>):Float {
        switch (expression) {
            case ENumber(value):
                return value;
            case EVariable(name):
                var found = environment.get(name);
                if (found == null) {
                    throw new EvalError("unbound_variable");
                }
                return found;
            case ENegate(inner):
                return -evaluateExpr(inner, environment);
            case EBinary(operation, left, right):
                var leftValue = evaluateExpr(left, environment);
                var rightValue = evaluateExpr(right, environment);
                var output = switch (operation) {
                    case "+": leftValue + rightValue;
                    case "-": leftValue - rightValue;
                    case "*": leftValue * rightValue;
                    case "/":
                        if (rightValue == 0.0) {
                            throw new EvalError("division_by_zero");
                        }
                        leftValue / rightValue;
                    default:
                        throw new EvalError("syntax_error");
                };
                if (!Math.isFinite(output)) {
                    throw new EvalError("division_by_zero");
                }
                return output;
            case ELet(name, valueExpression, bodyExpression):
                var bound = evaluateExpr(valueExpression, environment);
                var child = environment.copy();
                child.set(name, bound);
                return evaluateExpr(bodyExpression, child);
            case ECall(name, arguments):
                var expectedArity = switch (name) {
                    case "abs": 1;
                    case "min", "max", "pow": 2;
                    case "clamp": 3;
                    default: throw new EvalError("unknown_function");
                };
                if (arguments.length != expectedArity) {
                    throw new EvalError("arity_mismatch");
                }
                var values:Array<Float> = [];
                for (argument in arguments) {
                    values.push(evaluateExpr(argument, environment));
                }
                var output = switch (name) {
                    case "abs": Math.abs(values[0]);
                    case "min": Math.min(values[0], values[1]);
                    case "max": Math.max(values[0], values[1]);
                    case "pow": Math.pow(values[0], values[1]);
                    case "clamp": Math.min(Math.max(values[0], values[1]), values[2]);
                    default: throw new EvalError("unknown_function");
                };
                if (!Math.isFinite(output)) {
                    throw new EvalError("division_by_zero");
                }
                return output;
        }
    }

    public static function evaluateLine(line:String):String {
        try {
            var expression = new Parser(tokenize(line)).parseLine();
            var value = evaluateExpr(expression, new Map<String, Float>());
            return "ok " + formatFixed(value, 6);
        } catch (error:EvalError) {
            return "error " + error.code;
        } catch (_:haxe.Exception) {
            return "error syntax_error";
        }
    }

    public static function evaluateLines(lines:Array<String>):String {
        var buffer = new StringBuf();
        for (index in 0...lines.length) {
            if (index > 0) {
                buffer.add("\n");
            }
            buffer.add(evaluateLine(lines[index]));
        }
        return buffer.toString();
    }
}
