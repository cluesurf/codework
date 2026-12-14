// Anonymous pattern slots () match any node without binding unused names
OPTIONAL MATCH ()-->(mid:Item)-->()
WITH [10, 20, 30] AS triple, mid
WITH triple[1] AS middleValue, mid
RETURN middleValue, mid;
