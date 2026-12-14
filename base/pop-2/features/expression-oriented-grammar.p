comment Conditional expression yields a string directly into a binding;
vars n label;
7 -> n;
if rem(n, 2) = 0 then 'even' else 'odd' close -> label;
label =>
