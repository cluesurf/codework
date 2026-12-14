import fs from 'node:fs'

type Expression =
  | { kind: 'number'; value: number }
  | { kind: 'variable'; name: string }
  | { kind: 'negate'; expr: Expression }
  | { kind: 'binary'; operator: '+' | '-' | '*' | '/'; left: Expression; right: Expression }
  | { kind: 'let'; name: string; value: Expression; body: Expression }
  | { kind: 'call'; name: string; args: Expression[] }

class EvalFailure extends Error {
  code: string
  constructor(code: string) {
    super(code)
    this.code = code
  }
}

function tokenize(source: string): string[] {
  const tokens: string[] = []
  let index = 0
  while (index < source.length) {
    const ch = source[index]!
    if (/\s/.test(ch)) {
      index++
      continue
    }
    if (ch === '(' || ch === ')') {
      tokens.push(ch)
      index++
      continue
    }
    let end = index
    while (end < source.length && !/\s/.test(source[end]!) && source[end] !== '(' && source[end] !== ')') {
      end++
    }
    tokens.push(source.slice(index, end))
    index = end
  }
  return tokens
}

function isIdentifier(token: string): boolean {
  return /^[A-Za-z_][A-Za-z0-9_]*$/.test(token)
}

function isNumberLiteral(token: string): boolean {
  return /^-?\d+(?:\.\d+)?$/.test(token)
}

function parseLine(line: string): Expression {
  const tokens = tokenize(line)
  let position = 0

  function parseExpression(): Expression {
    if (position >= tokens.length) throw new EvalFailure('syntax_error')
    const token = tokens[position++]!
    if (token === ')') throw new EvalFailure('syntax_error')
    if (token !== '(') {
      if (isNumberLiteral(token)) return { kind: 'number', value: Number(token) }
      if (isIdentifier(token)) return { kind: 'variable', name: token }
      throw new EvalFailure('syntax_error')
    }

    if (position >= tokens.length || tokens[position] === ')') throw new EvalFailure('syntax_error')
    const head = tokens[position++]!

    if (head === 'let') {
      if (position >= tokens.length) throw new EvalFailure('syntax_error')
      const name = tokens[position++]!
      if (!isIdentifier(name)) throw new EvalFailure('syntax_error')
      const value = parseExpression()
      const body = parseExpression()
      if (position >= tokens.length || tokens[position++] !== ')') throw new EvalFailure('syntax_error')
      return { kind: 'let', name, value, body }
    }

    if (head === 'call') {
      if (position >= tokens.length) throw new EvalFailure('syntax_error')
      const name = tokens[position++]!
      if (!isIdentifier(name)) throw new EvalFailure('syntax_error')
      const args: Expression[] = []
      while (position < tokens.length && tokens[position] !== ')') args.push(parseExpression())
      if (position >= tokens.length || tokens[position++] !== ')') throw new EvalFailure('syntax_error')
      return { kind: 'call', name, args }
    }

    if (head === 'neg' || head === '+' || head === '-' || head === '*' || head === '/') {
      const args: Expression[] = []
      while (position < tokens.length && tokens[position] !== ')') args.push(parseExpression())
      if (position >= tokens.length || tokens[position++] !== ')') throw new EvalFailure('syntax_error')
      if (head === 'neg') {
        if (args.length !== 1) throw new EvalFailure('arity_mismatch')
        return { kind: 'negate', expr: args[0]! }
      }
      if (args.length !== 2) throw new EvalFailure('arity_mismatch')
      return { kind: 'binary', operator: head, left: args[0]!, right: args[1]! }
    }

    throw new EvalFailure('syntax_error')
  }

  const expression = parseExpression()
  if (position !== tokens.length) throw new EvalFailure('syntax_error')
  return expression
}

const BUILTIN_ARITY: Record<string, number> = {
  abs: 1,
  min: 2,
  max: 2,
  pow: 2,
  clamp: 3,
}

function evaluate(expr: Expression, environment: ReadonlyMap<string, number>): number {
  switch (expr.kind) {
    case 'number':
      return expr.value
    case 'variable': {
      const bound = environment.get(expr.name)
      if (bound === undefined) throw new EvalFailure('unbound_variable')
      return bound
    }
    case 'negate':
      return -evaluate(expr.expr, environment)
    case 'binary': {
      const left = evaluate(expr.left, environment)
      const right = evaluate(expr.right, environment)
      let result: number
      if (expr.operator === '+') result = left + right
      else if (expr.operator === '-') result = left - right
      else if (expr.operator === '*') result = left * right
      else {
        if (right === 0) throw new EvalFailure('division_by_zero')
        result = left / right
      }
      if (!Number.isFinite(result)) throw new EvalFailure('division_by_zero')
      return result
    }
    case 'let': {
      const value = evaluate(expr.value, environment)
      const nextEnvironment = new Map(environment)
      nextEnvironment.set(expr.name, value)
      return evaluate(expr.body, nextEnvironment)
    }
    case 'call': {
      const expected = BUILTIN_ARITY[expr.name]
      if (expected === undefined) throw new EvalFailure('unknown_function')
      if (expr.args.length !== expected) throw new EvalFailure('arity_mismatch')
      const values = expr.args.map(arg => evaluate(arg, environment))
      let result: number
      if (expr.name === 'abs') result = Math.abs(values[0]!)
      else if (expr.name === 'min') result = Math.min(values[0]!, values[1]!)
      else if (expr.name === 'max') result = Math.max(values[0]!, values[1]!)
      else if (expr.name === 'pow') result = Math.pow(values[0]!, values[1]!)
      else result = Math.min(Math.max(values[0]!, values[1]!), values[2]!)
      if (!Number.isFinite(result)) throw new EvalFailure('division_by_zero')
      return result
    }
  }
}

const filePath = process.argv[2]
if (!filePath) {
  console.error('Usage: main.ts <input_file>')
  process.exit(1)
}

const output: string[] = []
for (const raw of fs.readFileSync(filePath, 'utf8').split(/\r?\n/)) {
  const line = raw.trim()
  if (!line || line.startsWith('#')) continue
  try {
    const value = evaluate(parseLine(line), new Map())
    const normalized = Math.abs(value) < 1e-12 ? 0 : value
    output.push(`ok ${normalized.toFixed(6)}`)
  } catch (error) {
    output.push(`error ${error instanceof EvalFailure ? error.code : 'syntax_error'}`)
  }
}
console.log(output.join('\n'))
