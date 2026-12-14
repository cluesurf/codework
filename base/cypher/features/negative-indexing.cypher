WITH [10, 20, 30, 40, 50] AS items
WITH [items[-1], items[-2]] AS tailPair
RETURN tailPair[0] AS last,
       tailPair[1] AS secondLast;
