DEFINE TABLE invoice SCHEMAFULL;
DEFINE FIELD id ON invoice TYPE string ASSERT string::len($value) > 0;
DEFINE FIELD items ON invoice TYPE array<number> ASSERT array::len($value) >= 1;

-- Valid invoice conforms to the schema
CREATE invoice:ok SET id = "INV-100", items = [19.99, 5.00];

-- Non-conforming document violates the schema assertion
-- CREATE invoice:bad SET items = ["not-a-number"];
