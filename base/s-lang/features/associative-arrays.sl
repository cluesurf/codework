% Assoc_Type maps arbitrary string keys to typed values
variable scores = Assoc_Type[Int_Type];
scores["ada"] = 95;
scores["lin"] = 88;
scores["sam"] = 91;

scores["lin"] = 92;
vmessage("lin = %d", scores["lin"]);
vmessage("ada = %d", scores["ada"]);
