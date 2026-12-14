<?php
const IDENT_RE = '/\A[A-Za-z_][A-Za-z0-9_]*\z/';
const NUMBER_RE = '/\A-?\d+(?:\.\d+)?\z/';
const BUILTIN_ARITY = [
    'abs' => 1,
    'min' => 2,
    'max' => 2,
    'pow' => 2,
    'clamp' => 3,
];

final class EvalFailure extends Exception {
    public string $errorCode;

    public function __construct(string $code) {
        parent::__construct($code);
        $this->errorCode = $code;
    }
}

function tokenize(string $line): array {
    $tokens = [];
    $index = 0;
    $length = strlen($line);
    while ($index < $length) {
        $ch = $line[$index];
        if (ctype_space($ch)) {
            $index++;
            continue;
        }
        if ($ch === '(' || $ch === ')') {
            $tokens[] = $ch;
            $index++;
            continue;
        }
        $end = $index;
        while ($end < $length && !ctype_space($line[$end]) && $line[$end] !== '(' && $line[$end] !== ')') {
            $end++;
        }
        $tokens[] = substr($line, $index, $end - $index);
        $index = $end;
    }
    return $tokens;
}

final class Parser {
    private array $tokens;
    private int $pos = 0;
    private int $total;

    public function __construct(array $tokens) {
        $this->tokens = $tokens;
        $this->total = count($tokens);
    }

    public function parse(): array {
        $expr = $this->parseExpr();
        if ($this->pos !== $this->total) {
            throw new EvalFailure('syntax_error');
        }
        return $expr;
    }

    private function parseExpr(): array {
        if ($this->pos >= $this->total) {
            throw new EvalFailure('syntax_error');
        }
        $tok = $this->tokens[$this->pos++];
        if ($tok === ')') {
            throw new EvalFailure('syntax_error');
        }
        if ($tok !== '(') {
            if (preg_match(NUMBER_RE, $tok) === 1) {
                return ['num', (float)$tok];
            }
            if (preg_match(IDENT_RE, $tok) === 1) {
                return ['var', $tok];
            }
            throw new EvalFailure('syntax_error');
        }

        if ($this->pos >= $this->total || $this->tokens[$this->pos] === ')') {
            throw new EvalFailure('syntax_error');
        }
        $head = $this->tokens[$this->pos++];

        if ($head === 'let') {
            if ($this->pos >= $this->total) {
                throw new EvalFailure('syntax_error');
            }
            $name = $this->tokens[$this->pos++];
            if (preg_match(IDENT_RE, $name) !== 1) {
                throw new EvalFailure('syntax_error');
            }
            $valExpr = $this->parseExpr();
            $bodyExpr = $this->parseExpr();
            if ($this->pos >= $this->total || $this->tokens[$this->pos] !== ')') {
                throw new EvalFailure('syntax_error');
            }
            $this->pos++;
            return ['let', $name, $valExpr, $bodyExpr];
        }

        if ($head === 'call') {
            if ($this->pos >= $this->total) {
                throw new EvalFailure('syntax_error');
            }
            $name = $this->tokens[$this->pos++];
            if (preg_match(IDENT_RE, $name) !== 1) {
                throw new EvalFailure('syntax_error');
            }
            $args = [];
            while ($this->pos < $this->total && $this->tokens[$this->pos] !== ')') {
                $args[] = $this->parseExpr();
            }
            if ($this->pos >= $this->total || $this->tokens[$this->pos] !== ')') {
                throw new EvalFailure('syntax_error');
            }
            $this->pos++;
            return ['call', $name, $args];
        }

        if ($head === 'neg' || $head === '+' || $head === '-' || $head === '*' || $head === '/') {
            $args = [];
            while ($this->pos < $this->total && $this->tokens[$this->pos] !== ')') {
                $args[] = $this->parseExpr();
            }
            if ($this->pos >= $this->total || $this->tokens[$this->pos] !== ')') {
                throw new EvalFailure('syntax_error');
            }
            $this->pos++;
            if ($head === 'neg') {
                if (count($args) !== 1) {
                    throw new EvalFailure('arity_mismatch');
                }
                return ['neg', $args[0]];
            }
            if (count($args) !== 2) {
                throw new EvalFailure('arity_mismatch');
            }
            return ['bin', $head, $args[0], $args[1]];
        }

        throw new EvalFailure('syntax_error');
    }
}

function evaluate(array $expr, array $env): float {
    $kind = $expr[0];
    if ($kind === 'num') {
        return $expr[1];
    }
    if ($kind === 'var') {
        $name = $expr[1];
        if (!array_key_exists($name, $env)) {
            throw new EvalFailure('unbound_variable');
        }
        return $env[$name];
    }
    if ($kind === 'neg') {
        return -evaluate($expr[1], $env);
    }
    if ($kind === 'bin') {
        $op = $expr[1];
        $left = evaluate($expr[2], $env);
        $right = evaluate($expr[3], $env);
        if ($op === '+') {
            $out = $left + $right;
        } elseif ($op === '-') {
            $out = $left - $right;
        } elseif ($op === '*') {
            $out = $left * $right;
        } else {
            if ($right == 0.0) {
                throw new EvalFailure('division_by_zero');
            }
            $out = $left / $right;
        }
        if (!is_finite($out)) {
            throw new EvalFailure('division_by_zero');
        }
        return $out;
    }
    if ($kind === 'let') {
        $name = $expr[1];
        $val = evaluate($expr[2], $env);
        $childEnv = $env;
        $childEnv[$name] = $val;
        return evaluate($expr[3], $childEnv);
    }
    if ($kind === 'call') {
        $name = $expr[1];
        $args = $expr[2];
        if (!isset(BUILTIN_ARITY[$name])) {
            throw new EvalFailure('unknown_function');
        }
        if (count($args) !== BUILTIN_ARITY[$name]) {
            throw new EvalFailure('arity_mismatch');
        }
        $vals = [];
        foreach ($args as $arg) {
            $vals[] = evaluate($arg, $env);
        }
        try {
            if ($name === 'abs') {
                $out = abs($vals[0]);
            } elseif ($name === 'min') {
                $out = min($vals[0], $vals[1]);
            } elseif ($name === 'max') {
                $out = max($vals[0], $vals[1]);
            } elseif ($name === 'pow') {
                if ($vals[0] == 0.0 && $vals[1] < 0.0) {
                    throw new EvalFailure('division_by_zero');
                }
                if ($vals[0] < 0.0 && floor($vals[1]) != $vals[1]) {
                    throw new EvalFailure('division_by_zero');
                }
                $out = (float)($vals[0] ** $vals[1]);
            } else {
                $out = min(max($vals[0], $vals[1]), $vals[2]);
            }
        } catch (EvalFailure $e) {
            throw $e;
        } catch (Throwable $e) {
            throw new EvalFailure('division_by_zero');
        }
        if (!is_finite($out)) {
            throw new EvalFailure('division_by_zero');
        }
        return $out;
    }
    throw new EvalFailure('syntax_error');
}

if ($argc < 2) {
    fwrite(STDERR, "Usage: main.php <input_file>\n");
    exit(1);
}

$content = file_get_contents($argv[1]);
if ($content === false) {
    fwrite(STDERR, "Failed to read input file\n");
    exit(1);
}

$rawLines = preg_split('/\r?\n/', $content);
$output = [];
foreach ($rawLines as $raw) {
    $line = trim($raw);
    if ($line === '' || str_starts_with($line, '#')) {
        continue;
    }
    try {
        $parser = new Parser(tokenize($line));
        $val = evaluate($parser->parse(), []);
        $normalized = abs($val) < 1e-12 ? 0.0 : $val;
        $output[] = sprintf('ok %.6f', $normalized);
    } catch (EvalFailure $err) {
        $output[] = 'error ' . $err->errorCode;
    } catch (Throwable $err) {
        $output[] = 'error syntax_error';
    }
}

echo empty($output) ? '' : implode("\n", $output) . "\n";
