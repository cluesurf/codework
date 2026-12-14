comment Reachable chain survives sysgarbage while cyclic orphans are freed;
vars head orphan_a orphan_b;
consref(consref(consref('tail'))) -> head;
consref(false) -> orphan_a;
consref(orphan_a) -> orphan_b;
orphan_b -> cont(orphan_a);
false -> orphan_a;
false -> orphan_b;
sysgarbage();
cont(cont(cont(head))) =>
