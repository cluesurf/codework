export const KIND_NUMBER: i32 = 0;
export const KIND_VARIABLE: i32 = 1;
export const KIND_NEGATE: i32 = 2;
export const KIND_BINARY: i32 = 3;
export const KIND_LET: i32 = 4;
export const KIND_CALL: i32 = 5;

export class Expression {
  kind: i32;
  numberValue: f64;
  text: string;
  left: Expression | null;
  right: Expression | null;
  arguments: Array<Expression>;

  constructor(
    kind: i32,
    numberValue: f64 = 0.0,
    text: string = "",
    left: Expression | null = null,
    right: Expression | null = null,
    argumentsList: Array<Expression> = [],
  ) {
    this.kind = kind;
    this.numberValue = numberValue;
    this.text = text;
    this.left = left;
    this.right = right;
    this.arguments = argumentsList;
  }
}

export class EvalOutcome {
  ok: bool;
  value: f64;
  errorTag: string;

  constructor(ok: bool, value: f64, errorTag: string) {
    this.ok = ok;
    this.value = value;
    this.errorTag = errorTag;
  }
}

function isIdentifier(token: string): bool {
  if (token.length == 0) return false;
  const first = token.charCodeAt(0);
  if (!((first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first == 95)) return false;
  for (let index = 1; index < token.length; index++) {
    const ch = token.charCodeAt(index);
    if (!((ch >= 65 && ch <= 90) || (ch >= 97 && ch <= 122) || (ch >= 48 && ch <= 57) || ch == 95)) {
      return false;
    }
  }
  return true;
}

function isNumberToken(token: string): bool {
  if (token.length == 0) return false;
  let index = token.charCodeAt(0) == 45 ? 1 : 0;
  if (index >= token.length) return false;
  let seenDot = false;
  let seenDigit = false;
  while (index < token.length) {
    const ch = token.charCodeAt(index);
    if (ch >= 48 && ch <= 57) {
      seenDigit = true;
    } else if (ch == 46 && !seenDot && seenDigit && index + 1 < token.length) {
      seenDot = true;
    } else {
      return false;
    }
    index++;
  }
  return seenDigit;
}

function tokenize(source: string): Array<string> {
  const tokens = new Array<string>();
  let index = 0;
  while (index < source.length) {
    const ch = source.charCodeAt(index);
    if (ch == 32 || ch == 9 || ch == 10 || ch == 13) {
      index++;
    } else if (ch == 40) {
      tokens.push("(");
      index++;
    } else if (ch == 41) {
      tokens.push(")");
      index++;
    } else {
      const start = index;
      while (index < source.length) {
        const nextCh = source.charCodeAt(index);
        if (nextCh == 32 || nextCh == 9 || nextCh == 10 || nextCh == 13 || nextCh == 40 || nextCh == 41) break;
        index++;
      }
      tokens.push(source.slice(start, index));
    }
  }
  return tokens;
}

class Parser {
  tokens: Array<string>;
  position: i32 = 0;
  errorTag: string = "";

  constructor(tokens: Array<string>) {
    this.tokens = tokens;
  }

  parse(): Expression | null {
    if (this.position >= this.tokens.length) {
      this.errorTag = "syntax_error";
      return null;
    }
    const token = this.tokens[this.position++];
    if (token == ")") {
      this.errorTag = "syntax_error";
      return null;
    }
    if (token != "(") {
      if (isNumberToken(token)) return new Expression(KIND_NUMBER, F64.parseFloat(token));
      if (isIdentifier(token)) return new Expression(KIND_VARIABLE, 0.0, token);
      this.errorTag = "syntax_error";
      return null;
    }
    if (this.position >= this.tokens.length || this.tokens[this.position] == ")") {
      this.errorTag = "syntax_error";
      return null;
    }
    const head = this.tokens[this.position++];
    if (head == "let") {
      if (this.position >= this.tokens.length) { this.errorTag = "syntax_error"; return null; }
      const name = this.tokens[this.position++];
      if (!isIdentifier(name)) { this.errorTag = "syntax_error"; return null; }
      const valueExpr = this.parse();
      if (valueExpr === null) return null;
      const bodyExpr = this.parse();
      if (bodyExpr === null) return null;
      if (this.position >= this.tokens.length || this.tokens[this.position++] != ")") {
        this.errorTag = "syntax_error";
        return null;
      }
      return new Expression(KIND_LET, 0.0, name, valueExpr, bodyExpr);
    }
    if (head == "call") {
      if (this.position >= this.tokens.length) { this.errorTag = "syntax_error"; return null; }
      const name = this.tokens[this.position++];
      if (!isIdentifier(name)) { this.errorTag = "syntax_error"; return null; }
      const argumentsList = new Array<Expression>();
      while (this.position < this.tokens.length && this.tokens[this.position] != ")") {
        const argument = this.parse();
        if (argument === null) return null;
        argumentsList.push(argument);
      }
      if (this.position >= this.tokens.length || this.tokens[this.position++] != ")") {
        this.errorTag = "syntax_error";
        return null;
      }
      return new Expression(KIND_CALL, 0.0, name, null, null, argumentsList);
    }
    if (head == "neg" || head == "+" || head == "-" || head == "*" || head == "/") {
      const argumentsList = new Array<Expression>();
      while (this.position < this.tokens.length && this.tokens[this.position] != ")") {
        const argument = this.parse();
        if (argument === null) return null;
        argumentsList.push(argument);
      }
      if (this.position >= this.tokens.length || this.tokens[this.position++] != ")") {
        this.errorTag = "syntax_error";
        return null;
      }
      if (head == "neg") {
        if (argumentsList.length != 1) { this.errorTag = "arity_mismatch"; return null; }
        return new Expression(KIND_NEGATE, 0.0, "", argumentsList[0]);
      }
      if (argumentsList.length != 2) { this.errorTag = "arity_mismatch"; return null; }
      return new Expression(KIND_BINARY, 0.0, head, argumentsList[0], argumentsList[1]);
    }
    this.errorTag = "syntax_error";
    return null;
  }
}

function evalNode(node: Expression, environment: Map<string, f64>): EvalOutcome {
  if (node.kind == KIND_NUMBER) return new EvalOutcome(true, node.numberValue, "");
  if (node.kind == KIND_VARIABLE) {
    if (!environment.has(node.text)) return new EvalOutcome(false, 0.0, "unbound_variable");
    return new EvalOutcome(true, environment.get(node.text), "");
  }
  if (node.kind == KIND_NEGATE) {
    const inner = evalNode(changetype<Expression>(node.left), environment);
    if (!inner.ok) return inner;
    return new EvalOutcome(true, -inner.value, "");
  }
  if (node.kind == KIND_BINARY) {
    const leftOutcome = evalNode(changetype<Expression>(node.left), environment);
    if (!leftOutcome.ok) return leftOutcome;
    const rightOutcome = evalNode(changetype<Expression>(node.right), environment);
    if (!rightOutcome.ok) return rightOutcome;
    let result: f64 = 0.0;
    if (node.text == "+") result = leftOutcome.value + rightOutcome.value;
    else if (node.text == "-") result = leftOutcome.value - rightOutcome.value;
    else if (node.text == "*") result = leftOutcome.value * rightOutcome.value;
    else {
      if (rightOutcome.value == 0.0) return new EvalOutcome(false, 0.0, "division_by_zero");
      result = leftOutcome.value / rightOutcome.value;
    }
    if (!isFinite(result)) return new EvalOutcome(false, 0.0, "division_by_zero");
    return new EvalOutcome(true, result, "");
  }
  if (node.kind == KIND_LET) {
    const bound = evalNode(changetype<Expression>(node.left), environment);
    if (!bound.ok) return bound;
    const nextEnvironment = new Map<string, f64>();
    const keys = environment.keys();
    for (let index = 0; index < keys.length; index++) {
      const key = unchecked(keys[index]);
      nextEnvironment.set(key, environment.get(key));
    }
    nextEnvironment.set(node.text, bound.value);
    return evalNode(changetype<Expression>(node.right), nextEnvironment);
  }
  const values = new Array<f64>();
  for (let index = 0; index < node.arguments.length; index++) {
    const evaluated = evalNode(node.arguments[index], environment);
    if (!evaluated.ok) return evaluated;
    values.push(evaluated.value);
  }
  let result: f64 = 0.0;
  if (node.text == "abs") {
    if (values.length != 1) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.abs(values[0]);
  } else if (node.text == "min") {
    if (values.length != 2) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.min(values[0], values[1]);
  } else if (node.text == "max") {
    if (values.length != 2) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.max(values[0], values[1]);
  } else if (node.text == "pow") {
    if (values.length != 2) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.pow(values[0], values[1]);
  } else if (node.text == "clamp") {
    if (values.length != 3) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.min(Math.max(values[0], values[1]), values[2]);
  } else {
    return new EvalOutcome(false, 0.0, "unknown_function");
  }
  if (!isFinite(result)) return new EvalOutcome(false, 0.0, "division_by_zero");
  return new EvalOutcome(true, result, "");
}

export function evaluateLine(line: string): EvalOutcome {
  const tokens = tokenize(line);
  const parser = new Parser(tokens);
  const expression = parser.parse();
  if (expression === null) return new EvalOutcome(false, 0.0, parser.errorTag);
  if (parser.position != tokens.length) return new EvalOutcome(false, 0.0, "syntax_error");
  return evalNode(expression, new Map<string, f64>());
}
