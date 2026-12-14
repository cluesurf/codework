[JsonBag UNIT Basic
  <entries (a AssociationList)>
  <WHEN-READ (LAMBDA (self slot)
    (CDR (ASSOC slot (GETVALUE self 'entries))))>]

[ConfigBag UNIT Individual
  <SELF (a JsonBag with
    entries = (QUOTE ((host . "localhost"))))>]

(LIST (GETVALUE 'ConfigBag 'host)
      (GETVALUE 'ConfigBag 'missing)) ; => ("localhost" NIL)
