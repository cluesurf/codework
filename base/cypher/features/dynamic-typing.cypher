WITH 10 AS slot
WITH slot + 5 AS added, "ten" AS slot
RETURN added, size(slot) AS textLength;
