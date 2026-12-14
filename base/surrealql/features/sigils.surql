-- SurrealQL prefixes all parameter bindings with the $ sigil
LET $count = 2;
LET $scores = [10, 20];
LET $meta = { active: 1 };

RETURN $count + array::len($scores);
