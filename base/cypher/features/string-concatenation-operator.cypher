// Cypher 25 dedicated string concatenation operator ||
WITH "Ada" AS first, "Lovelace" AS last
WITH first || " " || last AS full_name
RETURN full_name;
