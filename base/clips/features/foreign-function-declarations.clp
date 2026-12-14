; External C functions register via AddUDF inside UserFunctions (userfunctions.c):
;   AddUDF(env, "c-abs", "l", 1, 1, "l", CAbsUDF, "CAbsUDF", NULL);
; Inside CAbsUDF: returnValue->integerValue = CreateInteger(env, labs(arg));

(deffunction c-abs (?value)
  (abs ?value))

(printout t (c-abs -42) crlf)
(printout t (c-abs 17) crlf)
