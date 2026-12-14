' OPTION BASE 0 indexes DIM a(2) as 0..2; OPTION BASE 1 indexes DIM b(3) as 1..3
OPTION BASE 1
DIM values(3) AS INTEGER
values(1) = 10: values(2) = 20: values(3) = 30
PRINT "base-1 index 1:"; values(1)
DIM zeroBased(0 TO 2) AS INTEGER
zeroBased(0) = 10: zeroBased(1) = 20: zeroBased(2) = 30
PRINT "base-0 index 1:"; zeroBased(1)
