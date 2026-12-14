public type NumberNode record {| string kind = "number"; float value; |};
public type VariableNode record {| string kind = "variable"; string name; |};
public type NegateNode record {| string kind = "negate"; Expression operand; |};
public type BinaryNode record {| string kind = "binary"; string operator; Expression left; Expression right; |};
public type LetNode record {| string kind = "let"; string name; Expression value; Expression body; |};
public type CallNode record {| string kind = "call"; string name; Expression[] arguments; |};
public type Expression NumberNode|VariableNode|NegateNode|BinaryNode|LetNode|CallNode;

function isIdentifier(string token) returns boolean {
    if token.length() == 0 {
        return false;
    }
    int first = token.getCodePoint(0);
    boolean validFirst = (first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first == 95;
    if !validFirst {
        return false;
    }
    int index = 1;
    while index < token.length() {
        int code = token.getCodePoint(index);
        boolean valid = (code >= 65 && code <= 90) || (code >= 97 && code <= 122) || (code >= 48 && code <= 57) || code == 95;
        if !valid {
            return false;
        }
        index += 1;
    }
    return true;
}

function isNumberToken(string token) returns boolean {
    if token.length() == 0 {
        return false;
    }
    int index = token.startsWith("-") ? 1 : 0;
    if index >= token.length() {
        return false;
    }
    boolean seenDot = false;
    boolean seenDigit = false;
    while index < token.length() {
        int code = token.getCodePoint(index);
        if code >= 48 && code <= 57 {
            seenDigit = true;
        } else if code == 46 && !seenDot && seenDigit && index + 1 < token.length() {
            seenDot = true;
        } else {
            return false;
        }
        index += 1;
    }
    return seenDigit;
}

function tokenizeLine(string sourceLine) returns string[] {
    string[] tokens = [];
    int length = sourceLine.length();
    int index = 0;
    while index < length {
        string ch = sourceLine.substring(index, index + 1);
        if ch == " " || ch == "\t" || ch == "\r" || ch == "\n" {
            index += 1;
        } else if ch == "(" || ch == ")" {
            tokens.push(ch);
            index += 1;
        } else {
            int end = index;
            while end < length {
                string nextCh = sourceLine.substring(end, end + 1);
                if nextCh == " " || nextCh == "\t" || nextCh == "\r" || nextCh == "\n" || nextCh == "(" || nextCh == ")" {
                    break;
                }
                end += 1;
            }
            tokens.push(sourceLine.substring(index, end));
            index = end;
        }
    }
    return tokens;
}

function parseExpression(string[] tokens, int startPosition) returns [Expression, int]|error {
    if startPosition >= tokens.length() {
        return error("syntax_error");
    }
    string token = tokens[startPosition];
    int position = startPosition + 1;
    if token == ")" {
        return error("syntax_error");
    }
    if token != "(" {
        if isNumberToken(token) {
            float value = check float:fromString(token);
            return [{value: value}, position];
        }
        if isIdentifier(token) {
            return [{name: token}, position];
        }
        return error("syntax_error");
    }
    if position >= tokens.length() || tokens[position] == ")" {
        return error("syntax_error");
    }
    string head = tokens[position];
    position += 1;
    if head == "let" {
        if position >= tokens.length() || !isIdentifier(tokens[position]) {
            return error("syntax_error");
        }
        string name = tokens[position];
        position += 1;
        [Expression, int] [valueExpr, afterValue] = check parseExpression(tokens, position);
        [Expression, int] [bodyExpr, afterBody] = check parseExpression(tokens, afterValue);
        if afterBody >= tokens.length() || tokens[afterBody] != ")" {
            return error("syntax_error");
        }
        return [{name: name, value: valueExpr, body: bodyExpr}, afterBody + 1];
    }
    if head == "call" {
        if position >= tokens.length() || !isIdentifier(tokens[position]) {
            return error("syntax_error");
        }
        string name = tokens[position];
        position += 1;
        Expression[] arguments = [];
        while position < tokens.length() && tokens[position] != ")" {
            [Expression, int] [argument, nextPos] = check parseExpression(tokens, position);
            arguments.push(argument);
            position = nextPos;
        }
        if position >= tokens.length() || tokens[position] != ")" {
            return error("syntax_error");
        }
        return [{name: name, arguments: arguments}, position + 1];
    }
    if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
        Expression[] arguments = [];
        while position < tokens.length() && tokens[position] != ")" {
            [Expression, int] [argument, nextPos] = check parseExpression(tokens, position);
            arguments.push(argument);
            position = nextPos;
        }
        if position >= tokens.length() || tokens[position] != ")" {
            return error("syntax_error");
        }
        if head == "neg" {
            if arguments.length() != 1 {
                return error("arity_mismatch");
            }
            return [{operand: arguments[0]}, position + 1];
        }
        if arguments.length() != 2 {
            return error("arity_mismatch");
        }
        return [{operator: head, left: arguments[0], right: arguments[1]}, position + 1];
    }
    return error("syntax_error");
}

function evalNode(Expression node, map<float> environment) returns float|error {
    if node is NumberNode {
        return node.value;
    }
    if node is VariableNode {
        float? bound = environment[node.name];
        if bound is () {
            return error("unbound_variable");
        }
        return bound;
    }
    if node is NegateNode {
        return -(check evalNode(node.operand, environment));
    }
    if node is BinaryNode {
        float leftValue = check evalNode(node.left, environment);
        float rightValue = check evalNode(node.right, environment);
        float result = 0.0;
        if node.operator == "+" {
            result = leftValue + rightValue;
        } else if node.operator == "-" {
            result = leftValue - rightValue;
        } else if node.operator == "*" {
            result = leftValue * rightValue;
        } else {
            if rightValue == 0.0 {
                return error("division_by_zero");
            }
            result = leftValue / rightValue;
        }
        if result.isNaN() || result.isInfinite() {
            return error("division_by_zero");
        }
        return result;
    }
    if node is LetNode {
        float boundValue = check evalNode(node.value, environment);
        map<float> nextEnv = environment.clone();
        nextEnv[node.name] = boundValue;
        return evalNode(node.body, nextEnv);
    }
    float[] evaluated = [];
    foreach Expression argument in node.arguments {
        evaluated.push(check evalNode(argument, environment));
    }
    float output = 0.0;
    if node.name == "abs" {
        if evaluated.length() != 1 { return error("arity_mismatch"); }
        output = float:abs(evaluated[0]);
    } else if node.name == "min" {
        if evaluated.length() != 2 { return error("arity_mismatch"); }
        output = float:min(evaluated[0], evaluated[1]);
    } else if node.name == "max" {
        if evaluated.length() != 2 { return error("arity_mismatch"); }
        output = float:max(evaluated[0], evaluated[1]);
    } else if node.name == "pow" {
        if evaluated.length() != 2 { return error("arity_mismatch"); }
        output = float:pow(evaluated[0], evaluated[1]);
    } else if node.name == "clamp" {
        if evaluated.length() != 3 { return error("arity_mismatch"); }
        output = float:min(float:max(evaluated[0], evaluated[1]), evaluated[2]);
    } else {
        return error("unknown_function");
    }
    if output.isNaN() || output.isInfinite() {
        return error("division_by_zero");
    }
    return output;
}

public function evaluateLine(string line) returns float|error {
    string[] tokens = tokenizeLine(line);
    [Expression, int] [expression, endPosition] = check parseExpression(tokens, 0);
    if endPosition != tokens.length() {
        return error("syntax_error");
    }
    return evalNode(expression, {});
}
