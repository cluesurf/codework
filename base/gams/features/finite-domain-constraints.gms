Set k / a, b, c /, d / 1*3 /;
Binary Variable pick(k, d);
Integer Variable val(k);
Variable obj;

Equation oneVal(k), allDiff(d), link(k), ltAB, ltBC, eqObj;
oneVal(k)..  sum(d, pick(k, d)) =e= 1;
allDiff(d).. sum(k, pick(k, d)) =e= 1;
link(k)..    val(k) =e= sum(d, ord(d) * pick(k, d));
ltAB..       val('a') + 1 =l= val('b');
ltBC..       val('b') + 1 =l= val('c');
eqObj..      obj =e= sum(k, val(k));

Model finiteDom / all /;
Solve finiteDom using mip minimizing obj;
Display val.l;
