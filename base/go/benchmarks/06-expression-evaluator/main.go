package main

import (
	"bufio"
	"fmt"
	"math"
	"os"
	"strconv"
	"strings"
)

type exprKind int

const (
	exprNumber exprKind = iota
	exprVariable
	exprNegate
	exprBinary
	exprLet
	exprCall
)

type expression struct {
	kind     exprKind
	value    float64
	name     string
	operator string
	left     *expression
	right    *expression
	args     []*expression
}

type scope struct {
	name   string
	value  float64
	parent *scope
}

func (s *scope) lookup(name string) (float64, bool) {
	for cur := s; cur != nil; cur = cur.parent {
		if cur.name == name {
			return cur.value, true
		}
	}
	return 0, false
}

type evalError struct {
	code string
}

func (e evalError) Error() string {
	return e.code
}

func isSpaceByte(b byte) bool {
	return b == ' ' || b == '\t' || b == '\n' || b == '\r' || b == '\v' || b == '\f'
}

func tokenize(line string) []string {
	var tokens []string
	i := 0
	for i < len(line) {
		ch := line[i]
		if isSpaceByte(ch) {
			i++
			continue
		}
		if ch == '(' || ch == ')' {
			tokens = append(tokens, line[i:i+1])
			i++
			continue
		}
		start := i
		for i < len(line) && !isSpaceByte(line[i]) && line[i] != '(' && line[i] != ')' {
			i++
		}
		tokens = append(tokens, line[start:i])
	}
	return tokens
}

func isIdentifier(token string) bool {
	if len(token) == 0 {
		return false
	}
	first := token[0]
	if !((first >= 'A' && first <= 'Z') || (first >= 'a' && first <= 'z') || first == '_') {
		return false
	}
	for i := 1; i < len(token); i++ {
		ch := token[i]
		if !((ch >= 'A' && ch <= 'Z') || (ch >= 'a' && ch <= 'z') || (ch >= '0' && ch <= '9') || ch == '_') {
			return false
		}
	}
	return true
}

func isNumberLiteral(token string) bool {
	if len(token) == 0 {
		return false
	}
	i := 0
	if token[i] == '-' {
		i++
		if i >= len(token) {
			return false
		}
	}
	intStart := i
	for i < len(token) && token[i] >= '0' && token[i] <= '9' {
		i++
	}
	if i == intStart {
		return false
	}
	if i == len(token) {
		return true
	}
	if token[i] != '.' {
		return false
	}
	i++
	fracStart := i
	for i < len(token) && token[i] >= '0' && token[i] <= '9' {
		i++
	}
	return i > fracStart && i == len(token)
}

type parser struct {
	tokens []string
	pos    int
}

func (p *parser) parseExpr() (*expression, error) {
	if p.pos >= len(p.tokens) {
		return nil, evalError{"syntax_error"}
	}
	tok := p.tokens[p.pos]
	p.pos++
	if tok == ")" {
		return nil, evalError{"syntax_error"}
	}
	if tok != "(" {
		if isNumberLiteral(tok) {
			v, err := strconv.ParseFloat(tok, 64)
			if err != nil {
				return nil, evalError{"syntax_error"}
			}
			return &expression{kind: exprNumber, value: v}, nil
		}
		if isIdentifier(tok) {
			return &expression{kind: exprVariable, name: tok}, nil
		}
		return nil, evalError{"syntax_error"}
	}

	if p.pos >= len(p.tokens) || p.tokens[p.pos] == ")" {
		return nil, evalError{"syntax_error"}
	}
	head := p.tokens[p.pos]
	p.pos++

	if head == "let" {
		if p.pos >= len(p.tokens) {
			return nil, evalError{"syntax_error"}
		}
		name := p.tokens[p.pos]
		p.pos++
		if !isIdentifier(name) {
			return nil, evalError{"syntax_error"}
		}
		valExpr, err := p.parseExpr()
		if err != nil {
			return nil, err
		}
		bodyExpr, err := p.parseExpr()
		if err != nil {
			return nil, err
		}
		if p.pos >= len(p.tokens) || p.tokens[p.pos] != ")" {
			return nil, evalError{"syntax_error"}
		}
		p.pos++
		return &expression{kind: exprLet, name: name, left: valExpr, right: bodyExpr}, nil
	}

	if head == "call" {
		if p.pos >= len(p.tokens) {
			return nil, evalError{"syntax_error"}
		}
		name := p.tokens[p.pos]
		p.pos++
		if !isIdentifier(name) {
			return nil, evalError{"syntax_error"}
		}
		var args []*expression
		for p.pos < len(p.tokens) && p.tokens[p.pos] != ")" {
			arg, err := p.parseExpr()
			if err != nil {
				return nil, err
			}
			args = append(args, arg)
		}
		if p.pos >= len(p.tokens) || p.tokens[p.pos] != ")" {
			return nil, evalError{"syntax_error"}
		}
		p.pos++
		return &expression{kind: exprCall, name: name, args: args}, nil
	}

	if head == "neg" || head == "+" || head == "-" || head == "*" || head == "/" {
		var args []*expression
		for p.pos < len(p.tokens) && p.tokens[p.pos] != ")" {
			arg, err := p.parseExpr()
			if err != nil {
				return nil, err
			}
			args = append(args, arg)
		}
		if p.pos >= len(p.tokens) || p.tokens[p.pos] != ")" {
			return nil, evalError{"syntax_error"}
		}
		p.pos++
		if head == "neg" {
			if len(args) != 1 {
				return nil, evalError{"arity_mismatch"}
			}
			return &expression{kind: exprNegate, left: args[0]}, nil
		}
		if len(args) != 2 {
			return nil, evalError{"arity_mismatch"}
		}
		return &expression{kind: exprBinary, operator: head, left: args[0], right: args[1]}, nil
	}

	return nil, evalError{"syntax_error"}
}

func parseLine(line string) (*expression, error) {
	p := parser{tokens: tokenize(line)}
	expr, err := p.parseExpr()
	if err != nil {
		return nil, err
	}
	if p.pos != len(p.tokens) {
		return nil, evalError{"syntax_error"}
	}
	return expr, nil
}

func builtinArity(name string) (int, bool) {
	switch name {
	case "abs":
		return 1, true
	case "min", "max", "pow":
		return 2, true
	case "clamp":
		return 3, true
	default:
		return 0, false
	}
}

func evaluate(expr *expression, env *scope) (float64, error) {
	switch expr.kind {
	case exprNumber:
		return expr.value, nil
	case exprVariable:
		v, ok := env.lookup(expr.name)
		if !ok {
			return 0, evalError{"unbound_variable"}
		}
		return v, nil
	case exprNegate:
		v, err := evaluate(expr.left, env)
		if err != nil {
			return 0, err
		}
		return -v, nil
	case exprBinary:
		left, err := evaluate(expr.left, env)
		if err != nil {
			return 0, err
		}
		right, err := evaluate(expr.right, env)
		if err != nil {
			return 0, err
		}
		var out float64
		switch expr.operator {
		case "+":
			out = left + right
		case "-":
			out = left - right
		case "*":
			out = left * right
		case "/":
			if right == 0 {
				return 0, evalError{"division_by_zero"}
			}
			out = left / right
		}
		if math.IsNaN(out) || math.IsInf(out, 0) {
			return 0, evalError{"division_by_zero"}
		}
		return out, nil
	case exprLet:
		val, err := evaluate(expr.left, env)
		if err != nil {
			return 0, err
		}
		child := &scope{name: expr.name, value: val, parent: env}
		return evaluate(expr.right, child)
	case exprCall:
		expected, ok := builtinArity(expr.name)
		if !ok {
			return 0, evalError{"unknown_function"}
		}
		if len(expr.args) != expected {
			return 0, evalError{"arity_mismatch"}
		}
		values := make([]float64, len(expr.args))
		for i, arg := range expr.args {
			v, err := evaluate(arg, env)
			if err != nil {
				return 0, err
			}
			values[i] = v
		}
		var out float64
		switch expr.name {
		case "abs":
			out = math.Abs(values[0])
		case "min":
			out = math.Min(values[0], values[1])
		case "max":
			out = math.Max(values[0], values[1])
		case "pow":
			out = math.Pow(values[0], values[1])
		case "clamp":
			out = math.Min(math.Max(values[0], values[1]), values[2])
		}
		if math.IsNaN(out) || math.IsInf(out, 0) {
			return 0, evalError{"division_by_zero"}
		}
		return out, nil
	default:
		return 0, evalError{"syntax_error"}
	}
}

func main() {
	if len(os.Args) < 2 {
		fmt.Fprintln(os.Stderr, "Usage: main.go <input_file>")
		os.Exit(1)
	}

	data, err := os.ReadFile(os.Args[1])
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}

	writer := bufio.NewWriter(os.Stdout)
	for _, raw := range strings.Split(string(data), "\n") {
		line := strings.TrimSpace(raw)
		if line == "" || strings.HasPrefix(line, "#") {
			continue
		}
		expr, err := parseLine(line)
		if err != nil {
			fmt.Fprintf(writer, "error %s\n", err.Error())
			continue
		}
		val, err := evaluate(expr, nil)
		if err != nil {
			fmt.Fprintf(writer, "error %s\n", err.Error())
			continue
		}
		if math.Abs(val) < 1e-12 {
			val = 0.0
		}
		fmt.Fprintf(writer, "ok %.6f\n", val)
	}
	writer.Flush()
}
