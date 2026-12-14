MODULE KeywordDelimitedBlocks;

PROCEDURE ClassifySign (n: INTEGER): TEXT =
BEGIN
  IF n > 0 THEN
    RETURN "positive";
  ELSIF n < 0 THEN
    RETURN "negative";
  ELSE
    RETURN "zero";
  END;
END ClassifySign;

BEGIN
  EVAL ClassifySign (5);
  EVAL ClassifySign (-2);
  EVAL ClassifySign (0);
END KeywordDelimitedBlocks.
