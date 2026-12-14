use strict;
use warnings;

sub fact { my $n = shift; return $n <= 1 ? 1 : $n * fact($n - 1); }

print "Hello, World! - Rayyan Anwar\n";
my ($x, $y, @out) = (0, 1);
for (1 .. 10) { push @out, $x; ($x, $y) = ($y, $x + $y); }
print "Fibonacci(10): @out\n";
print "Factorial(5): ", fact(5), "\n";
