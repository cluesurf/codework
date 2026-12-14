WITH 0 AS explicitTimeout, null AS missingTimeout
RETURN
  coalesce(explicitTimeout, 30) AS keptZero,
  coalesce(missingTimeout, 30) AS defaulted;
