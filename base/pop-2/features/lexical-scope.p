comment Partial application freezes outer base = 10 against dynamic shadowing;
vars base add_base;
10 -> base;
(lambda b x; x + b end)(% base %) -> add_base;

function caller;
  vars base;
  100 -> base;
  add_base(5)
end;

caller() =>
