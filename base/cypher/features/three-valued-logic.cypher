WITH [
  { name: "Ada", bonus: 10 },
  { name: "Ben", bonus: null }
] AS employees
RETURN
  (null = null) AS nullEqualsNull,
  (null AND false) AS nullAndFalse,
  (null OR true) AS nullOrTrue,
  [e IN employees WHERE e.bonus <> 10 | e.name] AS filtered;
