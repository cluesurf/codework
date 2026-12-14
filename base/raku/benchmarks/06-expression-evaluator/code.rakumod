unit module code;

class EvalError is Exception is export {
    has Str $.tag;
    method message { $.tag }
}

sub tokenize-line(Str:D $source) {
    my @tokens;
    my $length = $source.chars;
    my $index = 0;
    while $index < $length {
        my $ch = $source.substr($index, 1);
        if $ch ~~ /\s/ {
            $index++;
        } elsif $ch eq '(' || $ch eq ')' {
            @tokens.push($ch);
            $index++;
        } else {
            my $end = $index;
            while $end < $length && $source.substr($end, 1) !~~ /[\s | '(' | ')']/ {
                $end++;
            }
            @tokens.push($source.substr($index, $end - $index));
            $index = $end;
        }
    }
    @tokens
}

sub is-identifier(Str:D $token --> Bool) {
    so $token ~~ /^ <[A..Za..z_]> <[A..Za..z0..9_]>* $/
}

sub is-number(Str:D $token --> Bool) {
    so $token ~~ /^ '-'? \d+ ['.' \d+]? $/
}

sub parse-expression(@tokens, Int $position is rw) {
    EvalError.new(tag => 'syntax_error').throw if $position >= @tokens.elems;
    my $token = @tokens[$position++];
    EvalError.new(tag => 'syntax_error').throw if $token eq ')';
    if $token ne '(' {
        return ['number', $token.Num] if is-number($token);
        return ['variable', $token] if is-identifier($token);
        EvalError.new(tag => 'syntax_error').throw;
    }

    EvalError.new(tag => 'syntax_error').throw
        if $position >= @tokens.elems || @tokens[$position] eq ')';
    my $head = @tokens[$position++];

    if $head eq 'let' {
        EvalError.new(tag => 'syntax_error').throw if $position >= @tokens.elems;
        my $name = @tokens[$position++];
        EvalError.new(tag => 'syntax_error').throw unless is-identifier($name);
        my $value-expr = parse-expression(@tokens, $position);
        my $body-expr = parse-expression(@tokens, $position);
        EvalError.new(tag => 'syntax_error').throw
            if $position >= @tokens.elems || @tokens[$position++] ne ')';
        return ['let', $name, $value-expr, $body-expr];
    }

    if $head eq 'call' {
        EvalError.new(tag => 'syntax_error').throw if $position >= @tokens.elems;
        my $name = @tokens[$position++];
        EvalError.new(tag => 'syntax_error').throw unless is-identifier($name);
        my @arguments;
        while $position < @tokens.elems && @tokens[$position] ne ')' {
            @arguments.push(parse-expression(@tokens, $position));
        }
        EvalError.new(tag => 'syntax_error').throw
            if $position >= @tokens.elems || @tokens[$position++] ne ')';
        return ['call', $name, @arguments];
    }

    if $head eq any('neg', '+', '-', '*', '/') {
        my @arguments;
        while $position < @tokens.elems && @tokens[$position] ne ')' {
            @arguments.push(parse-expression(@tokens, $position));
        }
        EvalError.new(tag => 'syntax_error').throw
            if $position >= @tokens.elems || @tokens[$position++] ne ')';
        if $head eq 'neg' {
            EvalError.new(tag => 'arity_mismatch').throw if @arguments.elems != 1;
            return ['negate', @arguments[0]];
        }
        EvalError.new(tag => 'arity_mismatch').throw if @arguments.elems != 2;
        return ['binary', $head, @arguments[0], @arguments[1]];
    }

    EvalError.new(tag => 'syntax_error').throw;
}

sub eval-node($node, %environment) {
    given $node[0] {
        when 'number' { return $node[1] }
        when 'variable' {
            my $name = $node[1];
            EvalError.new(tag => 'unbound_variable').throw unless %environment{$name}:exists;
            return %environment{$name};
        }
        when 'negate' { return -eval-node($node[1], %environment) }
        when 'binary' {
            my Num $left = eval-node($node[2], %environment).Num;
            my Num $right = eval-node($node[3], %environment).Num;
            my Num $result;
            given $node[1] {
                when '+' { $result = $left + $right }
                when '-' { $result = $left - $right }
                when '*' { $result = $left * $right }
                when '/' {
                    EvalError.new(tag => 'division_by_zero').throw if $right == 0e0;
                    $result = $left / $right;
                }
            }
            EvalError.new(tag => 'division_by_zero').throw if $result.isNaN || $result == Inf || $result == -Inf;
            return $result;
        }
        when 'let' {
            my $bound = eval-node($node[2], %environment);
            my %next = %environment;
            %next{$node[1]} = $bound;
            return eval-node($node[3], %next);
        }
        when 'call' {
            my $name = $node[1];
            my @values = $node[2].map({ eval-node($_, %environment).Num });
            my Num $result;
            given $name {
                when 'abs' {
                    EvalError.new(tag => 'arity_mismatch').throw if @values.elems != 1;
                    $result = @values[0].abs.Num;
                }
                when 'min' {
                    EvalError.new(tag => 'arity_mismatch').throw if @values.elems != 2;
                    $result = min(@values[0], @values[1]).Num;
                }
                when 'max' {
                    EvalError.new(tag => 'arity_mismatch').throw if @values.elems != 2;
                    $result = max(@values[0], @values[1]).Num;
                }
                when 'pow' {
                    EvalError.new(tag => 'arity_mismatch').throw if @values.elems != 2;
                    $result = (@values[0] ** @values[1]).Num;
                }
                when 'clamp' {
                    EvalError.new(tag => 'arity_mismatch').throw if @values.elems != 3;
                    $result = min(max(@values[0], @values[1]), @values[2]).Num;
                }
                default { EvalError.new(tag => 'unknown_function').throw }
            }
            EvalError.new(tag => 'division_by_zero').throw if $result.isNaN || $result == Inf || $result == -Inf;
            return $result;
        }
    }
}

sub evaluate-line(Str:D $line) is export {
    my @tokens = tokenize-line($line);
    my Int $position = 0;
    my $ast = parse-expression(@tokens, $position);
    EvalError.new(tag => 'syntax_error').throw if $position != @tokens.elems;
    eval-node($ast, {})
}
