#!/usr/bin/env perl
use strict;
use warnings;

if (@ARGV < 1) {
    die "Usage: main.pl <expressions_file>\n";
}

my $INF = 9**9**9;

sub is_finite {
    my ($v) = @_;
    return defined($v) && $v == $v && $v != $INF && $v != -$INF;
}

sub tokenize {
    my ($line) = @_;
    my @tokens;
    my $len = length($line);
    my $i = 0;
    while ($i < $len) {
        my $ch = substr($line, $i, 1);
        if ($ch =~ /\s/) {
            $i++;
            next;
        }
        if ($ch eq '(' || $ch eq ')') {
            push @tokens, $ch;
            $i++;
            next;
        }
        my $j = $i;
        while ($j < $len) {
            my $c = substr($line, $j, 1);
            last if $c =~ /\s/ || $c eq '(' || $c eq ')';
            $j++;
        }
        push @tokens, substr($line, $i, $j - $i);
        $i = $j;
    }
    return \@tokens;
}

sub is_ident {
    my ($tok) = @_;
    return $tok =~ /\A[A-Za-z_][A-Za-z0-9_]*\z/;
}

sub is_number {
    my ($tok) = @_;
    return $tok =~ /\A-?\d+(?:\.\d+)?\z/;
}

sub parse_line {
    my ($line) = @_;
    my $tokens = tokenize($line);
    my $pos = 0;
    my $n = scalar(@$tokens);

    my $parse_expr;
    $parse_expr = sub {
        die "ERR:syntax_error\n" if $pos >= $n;
        my $tok = $tokens->[$pos++];
        die "ERR:syntax_error\n" if $tok eq ')';
        if ($tok ne '(') {
            return ['num', 0.0 + $tok] if is_number($tok);
            return ['var', $tok] if is_ident($tok);
            die "ERR:syntax_error\n";
        }
        die "ERR:syntax_error\n" if $pos >= $n || $tokens->[$pos] eq ')';
        my $head = $tokens->[$pos++];

        if ($head eq 'let') {
            die "ERR:syntax_error\n" if $pos >= $n;
            my $name = $tokens->[$pos++];
            die "ERR:syntax_error\n" unless is_ident($name);
            my $val = $parse_expr->();
            my $body = $parse_expr->();
            die "ERR:syntax_error\n" if $pos >= $n || $tokens->[$pos++] ne ')';
            return ['let', $name, $val, $body];
        }

        if ($head eq 'call') {
            die "ERR:syntax_error\n" if $pos >= $n;
            my $name = $tokens->[$pos++];
            die "ERR:syntax_error\n" unless is_ident($name);
            my @args;
            while ($pos < $n && $tokens->[$pos] ne ')') {
                push @args, $parse_expr->();
            }
            die "ERR:syntax_error\n" if $pos >= $n || $tokens->[$pos++] ne ')';
            return ['call', $name, \@args];
        }

        if ($head eq 'neg' || $head eq '+' || $head eq '-' || $head eq '*' || $head eq '/') {
            my @args;
            while ($pos < $n && $tokens->[$pos] ne ')') {
                push @args, $parse_expr->();
            }
            die "ERR:syntax_error\n" if $pos >= $n || $tokens->[$pos++] ne ')';
            if ($head eq 'neg') {
                die "ERR:arity_mismatch\n" if @args != 1;
                return ['neg', $args[0]];
            }
            die "ERR:arity_mismatch\n" if @args != 2;
            return ['bin', $head, $args[0], $args[1]];
        }

        die "ERR:syntax_error\n";
    };

    my $expr = $parse_expr->();
    die "ERR:syntax_error\n" if $pos != $n;
    return $expr;
}

my %ARITY = (
    abs   => 1,
    min   => 2,
    max   => 2,
    pow   => 2,
    clamp => 3,
);

sub eval_expr {
    my ($expr, $env) = @_;
    my $kind = $expr->[0];

    if ($kind eq 'num') {
        return $expr->[1];
    }
    if ($kind eq 'var') {
        my $name = $expr->[1];
        die "ERR:unbound_variable\n" unless exists $env->{$name};
        return $env->{$name};
    }
    if ($kind eq 'neg') {
        return -eval_expr($expr->[1], $env);
    }
    if ($kind eq 'bin') {
        my ($op, $left, $right) = ($expr->[1], $expr->[2], $expr->[3]);
        my $l = eval_expr($left, $env);
        my $r = eval_expr($right, $env);
        my $out;
        if ($op eq '+') {
            $out = $l + $r;
        } elsif ($op eq '-') {
            $out = $l - $r;
        } elsif ($op eq '*') {
            $out = $l * $r;
        } else {
            die "ERR:division_by_zero\n" if $r == 0;
            $out = $l / $r;
        }
        die "ERR:division_by_zero\n" unless is_finite($out);
        return $out;
    }
    if ($kind eq 'let') {
        my ($name, $val_expr, $body_expr) = ($expr->[1], $expr->[2], $expr->[3]);
        my $val = eval_expr($val_expr, $env);
        my %child = %$env;
        $child{$name} = $val;
        return eval_expr($body_expr, \%child);
    }
    if ($kind eq 'call') {
        my ($name, $args) = ($expr->[1], $expr->[2]);
        die "ERR:unknown_function\n" unless exists $ARITY{$name};
        die "ERR:arity_mismatch\n" if @$args != $ARITY{$name};
        my @vals = map { eval_expr($_, $env) } @$args;
        my $out;
        if ($name eq 'abs') {
            $out = abs($vals[0]);
        } elsif ($name eq 'min') {
            $out = $vals[0] < $vals[1] ? $vals[0] : $vals[1];
        } elsif ($name eq 'max') {
            $out = $vals[0] > $vals[1] ? $vals[0] : $vals[1];
        } elsif ($name eq 'pow') {
            $out = $vals[0] ** $vals[1];
        } else {
            my ($v, $lo, $hi) = @vals;
            $out = $v < $lo ? $lo : ($v > $hi ? $hi : $v);
        }
        die "ERR:division_by_zero\n" unless is_finite($out);
        return $out;
    }
    die "ERR:syntax_error\n";
}

open my $fh, '<', $ARGV[0] or die "Failed to open $ARGV[0]: $!\n";
while (my $raw = <$fh>) {
    $raw =~ s/\A\s+//;
    $raw =~ s/\s+\z//;
    next if $raw eq '' || substr($raw, 0, 1) eq '#';

    my $result;
    my $ok = eval {
        my $ast = parse_line($raw);
        $result = eval_expr($ast, {});
        1;
    };
    if ($ok) {
        $result = 0.0 if abs($result) < 1e-12;
        printf "ok %.6f\n", $result;
    } else {
        my $err = $@ || '';
        if ($err =~ /\AERR:([a-z_]+)/) {
            print "error $1\n";
        } else {
            print "error syntax_error\n";
        }
    }
}
close $fh;
