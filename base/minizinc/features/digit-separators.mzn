% Underscores separate digit groups without altering the parsed integer value.
int: one_million = 1_000_000;
bool: matches_plain = (one_million == 1000000);

constraint assert(matches_plain, "digit separator literal must equal 1000000");

solve satisfy;
output [
  "1_000_000 == 1000000 -> ", show(matches_plain), "\n"
];
