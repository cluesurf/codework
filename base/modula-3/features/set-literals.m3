MODULE SetLiterals;

TYPE
  Tag = {Red, Blue, Green};
  TagSet = SET OF Tag;

PROCEDURE UniqueTagCount (): INTEGER =
CONST
  Tags = TagSet {Tag.Red, Tag.Blue, Tag.Red, Tag.Green};
VAR
  count: INTEGER := 0;
BEGIN
  FOR tag := FIRST (Tag) TO LAST (Tag) DO
    IF tag IN Tags THEN
      INC (count);
    END;
  END;
  RETURN count;
END UniqueTagCount;

BEGIN
  <* ASSERT UniqueTagCount () = 3 *>
END SetLiterals.
