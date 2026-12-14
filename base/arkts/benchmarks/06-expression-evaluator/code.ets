export const KIND_NUMBER: int = 0;
export const KIND_VARIABLE: int = 1;
export const KIND_NEGATE: int = 2;
export const KIND_BINARY: int = 3;
export const KIND_LET: int = 4;
export const KIND_CALL: int = 5;

export class Expression {
  kind: int;
  numberValue: double;
  text: string;
  left: Expression | null;
  right: Expression | null;
  argumentsList: Array<Expression>;

  constructor(
    kind: int,
    numberValue: double,
    text: string,
    left: Expression | null,
    right: Expression | null,
    argumentsList: Array<Expression>,
  ) {
    this.kind = kind;
    this.numberValue = numberValue;
    this.text = text;
    this.left = left;
    this.right = right;
    this.argumentsList = argumentsList;
  }
}

export class EvalOutcome {
  ok: boolean;
  value: double;
  errorTag: string;

  constructor(ok: boolean, value: double, errorTag: string) {
    this.ok = ok;
    this.value = value;
    this.errorTag = errorTag;
  }
}

function isIdentifier(token: string): boolean {
  if (token.length === 0) return false;
  const first: int = token.charCodeAt(0) as int;
  if (!((first >= 65 && first <= 90) || (first >= 97 && first <= 122) || first === 95)) return false;
  for (let index: int = 1; index < token.length; index++) {
    const ch: int = token.charCodeAt(index) as int;
    if (!((ch >= 65 && ch <= 90) || (ch >= 97 && ch <= 122) || (ch >= 48 && ch <= 57) || ch === 95)) {
      return false;
    }
  }
  return true;
}

function isNumberToken(token: string): boolean {
  if (token.length === 0) return false;
  let index: int = (token.charCodeAt(0) as int) === 45 ? 1 : 0;
  if (index >= token.length) return false;
  let seenDot: boolean = false;
  let seenDigit: boolean = false;
  while (index < token.length) {
    const ch: int = token.charCodeAt(index) as int;
    if (ch >= 48 && ch <= 57) {
      seenDigit = true;
    } else if (ch === 46 && !seenDot && seenDigit && index + 1 < token.length) {
      seenDot = true;
    } else {
      return false;
    }
    index += 1;
  }
  return seenDigit;
}

function tokenize(source: string): Array<string> {
  const tokens: Array<string> = new Array<string>();
  let index: int = 0;
  while (index < source.length) {
    const ch: int = source.charCodeAt(index) as int;
    if (ch === 32 || ch === 9 || ch === 10 || ch === 13) {
      index += 1;
    } else if (ch === 40) {
      tokens.push("(");
      index += 1;
    } else if (ch === 41) {
      tokens.push(")");
      index += 1;
    } else {
      const start: int = index;
      while (index < source.length) {
        const nextCh: int = source.charCodeAt(index) as int;
        if (nextCh === 32 || nextCh === 9 || nextCh === 10 || nextCh === 13 || nextCh === 40 || nextCh === 41) break;
        index += 1;
      }
      tokens.push(source.slice(start, index));
    }
  }
  return tokens;
}

class Parser {
  tokens: Array<string>;
  position: int = 0;
  errorTag: string = "";

  constructor(tokens: Array<string>) {
    this.tokens = tokens;
  }

  parse(): Expression | null {
    if (this.position >= this.tokens.length) { this.errorTag = "syntax_error"; return null; }
    const token: string = this.tokens[this.position++];
    if (token === ")") { this.errorTag = "syntax_error"; return null; }
    if (token !== "(") {
      if (isNumberToken(token)) {
        return new Expression(KIND_NUMBER, Double.parseFloat(token), "", null, null, new Array<Expression>());
      }
      if (isIdentifier(token)) {
        return new Expression(KIND_VARIABLE, 0.0, token, null, null, new Array<Expression>());
      }
      this.errorTag = "syntax_error";
      return null;
    }
    if (this.position >= this.tokens.length || this.tokens[this.position] === ")") {
      this.errorTag = "syntax_error";
      return null;
    }
    const head: string = this.tokens[this.position++];
    if (head === "let") {
      if (this.position >= this.tokens.length) { this.errorTag = "syntax_error"; return null; }
      const name: string = this.tokens[this.position++];
      if (!isIdentifier(name)) { this.errorTag = "syntax_error"; return null; }
      const valueExpr: Expression | null = this.parse();
      if (valueExpr === null) return null;
      const bodyExpr: Expression | null = this.parse();
      if (bodyExpr === null) return null;
      if (this.position >= this.tokens.length || this.tokens[this.position++] !== ")") {
        this.errorTag = "syntax_error";
        return null;
      }
      return new Expression(KIND_LET, 0.0, name, valueExpr, bodyExpr, new Array<Expression>());
    }
    if (head === "call") {
      if (this.position >= this.tokens.length) { this.errorTag = "syntax_error"; return null; }
      const name: string = this.tokens[this.position++];
      if (!isIdentifier(name)) { this.errorTag = "syntax_error"; return null; }
      const argumentsList: Array<Expression> = new Array<Expression>();
      while (this.position < this.tokens.length && this.tokens[this.position] !== ")") {
        const argument: Expression | null = this.parse();
        if (argument === null) return null;
        argumentsList.push(argument);
      }
      if (this.position >= this.tokens.length || this.tokens[this.position++] !== ")") {
        this.errorTag = "syntax_error";
        return null;
      }
      return new Expression(KIND_CALL, 0.0, name, null, null, argumentsList);
    }
    if (head === "neg" || head === "+" || head === "-" || head === "*" || head === "/") {
      const argumentsList: Array<Expression> = new Array<Expression>();
      while (this.position < this.tokens.length && this.tokens[this.position] !== ")") {
        const argument: Expression | null = this.parse();
        if (argument === null) return null;
        argumentsList.push(argument);
      }
      if (this.position >= this.tokens.length || this.tokens[this.position++] !== ")") {
        this.errorTag = "syntax_error";
        return null;
      }
      if (head === "neg") {
        if (argumentsList.length !== 1) { this.errorTag = "arity_mismatch"; return null; }
        return new Expression(KIND_NEGATE, 0.0, "", argumentsList[0], null, new Array<Expression>());
      }
      if (argumentsList.length !== 2) { this.errorTag = "arity_mismatch"; return null; }
      return new Expression(KIND_BINARY, 0.0, head, argumentsList[0], argumentsList[1], new Array<Expression>());
    }
    this.errorTag = "syntax_error";
    return null;
  }
}

function evalNode(node: Expression, environment: Map<string, double>): EvalOutcome {
  if (node.kind === KIND_NUMBER) return new EvalOutcome(true, node.numberValue, "");
  if (node.kind === KIND_VARIABLE) {
    const bound: double | undefined = environment.get(node.text);
    if (bound === undefined) return new EvalOutcome(false, 0.0, "unbound_variable");
    return new EvalOutcome(true, bound, "");
  }
  if (node.kind === KIND_NEGATE) {
    const inner: EvalOutcome = evalNode(node.left!, environment);
    if (!inner.ok) return inner;
    return new EvalOutcome(true, -inner.value, "");
  }
  if (node.kind === KIND_BINARY) {
    const leftOutcome: EvalOutcome = evalNode(node.left!, environment);
    if (!leftOutcome.ok) return leftOutcome;
    const rightOutcome: EvalOutcome = evalNode(node.right!, environment);
    if (!rightOutcome.ok) return rightOutcome;
    let result: double = 0.0;
    if (node.text === "+") result = leftOutcome.value + rightOutcome.value;
    else if (node.text === "-") result = leftOutcome.value - rightOutcome.value;
    else if (node.text === "*") result = leftOutcome.value * rightOutcome.value;
    else {
      if (rightOutcome.value === 0.0) return new EvalOutcome(false, 0.0, "division_by_zero");
      result = leftOutcome.value / rightOutcome.value;
    }
    if (!Double.isFinite(result)) return new EvalOutcome(false, 0.0, "division_by_zero");
    return new EvalOutcome(true, result, "");
  }
  if (node.kind === KIND_LET) {
    const bound: EvalOutcome = evalNode(node.left!, environment);
    if (!bound.ok) return bound;
    const nextEnvironment: Map<string, double> = new Map<string, double>();
    environment.forEach((value: double, key: string) => {
      nextEnvironment.set(key, value);
    });
    nextEnvironment.set(node.text, bound.value);
    return evalNode(node.right!, nextEnvironment);
  }
  const values: Array<double> = new Array<double>();
  for (let index: int = 0; index < node.argumentsList.length; index++) {
    const evaluated: EvalOutcome = evalNode(node.argumentsList[index], environment);
    if (!evaluated.ok) return evaluated;
    values.push(evaluated.value);
  }
  let result: double = 0.0;
  if (node.text === "abs") {
    if (values.length !== 1) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.abs(values[0]);
  } else if (node.text === "min") {
    if (values.length !== 2) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.min(values[0], values[1]);
  } else if (node.text === "max") {
    if (values.length !== 2) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.max(values[0], values[1]);
  } else if (node.text === "pow") {
    if (values.length !== 2) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.pow(values[0], values[1]);
  } else if (node.text === "clamp") {
    if (values.length !== 3) return new EvalOutcome(false, 0.0, "arity_mismatch");
    result = Math.min(Math.max(values[0], values[1]), values[2]);
  } else {
    return new EvalOutcome(false, 0.0, "unknown_function");
  }
  if (!Double.isFinite(result)) return new EvalOutcome(false, 0.0, "division_by_zero");
  return new EvalOutcome(true, result, "");
}

export function evaluateLine(line: string): EvalOutcome {
  const tokens: Array<string> = tokenize(line);
  const parser: Parser = new Parser(tokens);
  const expression: Expression | null = parser.parse();
  if (expression === null) return new EvalOutcome(false, 0.0, parser.errorTag);
  if (parser.position !== tokens.length) return new EvalOutcome(false, 0.0, "syntax_error");
  return evalNode(expression, new Map<string, double>());
}
