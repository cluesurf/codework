-- Prefix coupled path-temporal operators (AG, AF, AX, EG, EF, EX, !)
AG (a = 3 && b = 4 && c = 5 -> scaled = (a + b) * c)
EF (scaled = 35)
AX (EX (!error && scaled = 35))
