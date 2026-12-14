(* No-spread LAMBDA binds N to argument count and reads via ARG *)
(DEFINEQ
  (SUM-ALL (LAMBDA N
    (FOR I FROM 1 TO N SUM (ARG N I)))))

(PRINT (SUM-ALL 1 2 3 4))
