WITH null AS nickname, "" AS emptyName
RETURN
  CASE WHEN nickname IS NULL THEN "guest" ELSE nickname END AS displayName,
  nickname IS NULL AS isAbsent,
  emptyName IS NULL AS emptyIsNull;
