DEFINE TABLE widths SCHEMAFULL;
DEFINE FIELD small ON widths TYPE int ASSERT $value >= -128 && $value <= 127;
DEFINE FIELD port ON widths TYPE int ASSERT $value >= 0 && $value <= 65535;
DEFINE FIELD counter ON widths TYPE int;

CREATE widths:sample SET small = 127, port = 65535, counter = 1000000000000;

SELECT
  { value: small, bytes: 1 } AS small,
  { value: port, bytes: 2 } AS port,
  { value: counter, bytes: 8 } AS counter
FROM ONLY widths:sample;
