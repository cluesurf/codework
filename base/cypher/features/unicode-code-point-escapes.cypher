// Cypher decodes \uXXXX Unicode escapes including UTF-16 surrogate pairs
WITH "\u03BB \uD83D\uDE80" AS badge
RETURN badge, size(badge) AS codeUnits;
