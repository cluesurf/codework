? (.NULL. = .NULL.)   && .NULL.
? (.NULL. AND .F.)    && .F.
? (.NULL. OR .T.)     && .T.

CREATE CURSOR bonuses (name C(10), bonus I NULL)
INSERT INTO bonuses VALUES ("Ada", 10)
INSERT INTO bonuses VALUES ("Ben", .NULL.)

SELECT name FROM bonuses ;
  WHERE bonus <> 10 ;
  INTO CURSOR non_ten
? RECCOUNT("non_ten")  && 0 (Ben's NULL row is excluded)
