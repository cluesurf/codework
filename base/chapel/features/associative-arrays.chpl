var names: domain(string) = {"ada", "lin", "sam"};
var scores: [names] int;

scores["ada"] = 95;
scores["lin"] = 88;
scores["sam"] = 91;

scores["lin"] = 92;

assert(scores["lin"] == 92 && scores["ada"] == 95);
writeln("lin=", scores["lin"], " ada=", scores["ada"]);
