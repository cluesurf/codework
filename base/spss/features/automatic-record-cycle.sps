DATA LIST FREE / emp (A8) sales (F8.0).
BEGIN DATA
Ada 100
Ben 250
Cam 150
END DATA.
LEAVE grand_total.
COMPUTE grand_total = SUM(grand_total, sales).
COMPUTE is_last = ($CASENUM = 3).
TEMPORARY.
SELECT IF is_last.
LIST VARIABLES=grand_total.
EXECUTE.
