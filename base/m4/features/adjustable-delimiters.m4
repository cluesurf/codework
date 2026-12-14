divert(`-1')dnl
changequote(`<<', `>>')dnl
define(<<quoted>>, <<she said "it's #ok#">>)dnl
changequote(<<`>>, <<'>>)dnl
divert(`0')dnl
quoted
