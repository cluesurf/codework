type FourInts : array 1 .. 4 of int

var block : ^FourInts
new block
block ^ (1) := 5
block ^ (2) := 10
block ^ (3) := 15
block ^ (4) := 20

var total : int := 0
for i : 1 .. 4
    total := total + block ^ (i)
end for

free block
block := nil
put total
