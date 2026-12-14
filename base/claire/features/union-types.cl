[formatId(id:(integer U string)) : string ->
  case id
    (integer ("#" /+ string!(id)),
     string ("@" /+ id))]

[main() : void ->
  printf("~A ~A\n", formatId(42), formatId("ada"))]
