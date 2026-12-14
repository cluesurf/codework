UNWIND ["-4", "12"] AS rawText
CALL (rawText) {
  WITH toInteger(rawText) AS parsed
  WITH CASE WHEN parsed > 0 THEN parsed ELSE 1 / 0 END AS positive
  RETURN positive
} IN TRANSACTIONS OF 1 ROW ON ERROR CONTINUE REPORT STATUS AS status
RETURN rawText,
       CASE WHEN status.errorMessage IS NOT NULL THEN 0 ELSE positive END AS result;
