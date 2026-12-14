divert(`-1')dnl
define(`count', `2')dnl
define(`list_len', `$#')dnl
define(`meta_active', `1')dnl
define(`combine', `eval($1 + list_len(shift($@)))')dnl
divert(`0')dnl
combine(count, 10, 20)
