use MONKEY-SEE-NO-EVAL;

my Str $first-expression  = '6 * 7';
my Str $second-expression = '10 + 5 * 2';

say EVAL($first-expression);
say EVAL($second-expression);
