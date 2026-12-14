INSERT FILE='code.sps'.

DATA LIST FREE / category (A16) value (F8.2).
BEGIN DATA
alpha 10.0
alpha 12.0
alpha 14.0
alpha 16.0
alpha 18.0
beta 2.0
beta 4.0
beta 6.0
beta 8.0
gamma 100.0
gamma 100.0
gamma 106.0
END DATA.

!group_summary.
EXECUTE.
