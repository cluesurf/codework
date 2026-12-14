DEFINE TABLE timer_tick SCHEMAFULL;
DEFINE FIELD seq ON timer_tick TYPE int;

-- Declarative live query subscription streams updates while active
LET $running = true;
LET $live_id = LIVE SELECT * FROM timer_tick WHERE $running = true;

CREATE timer_tick SET seq = 1;

-- Stop streaming updates when running becomes false
KILL $live_id;
