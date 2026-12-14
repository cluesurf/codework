MODULE IdentityComparisons;

TYPE
  ItemNode = OBJECT
    value: INTEGER;
  END;

PROCEDURE IsSameIdentity (left, right: ItemNode): BOOLEAN =
BEGIN
  RETURN left = right;
END IsSameIdentity;

VAR
  first := NEW (ItemNode, value := 1);
  second := NEW (ItemNode, value := 1);
  same := first;
  equalValues := first.value = second.value;
BEGIN
  <* ASSERT equalValues *>
  <* ASSERT IsSameIdentity (first, same) *>
  <* ASSERT NOT IsSameIdentity (first, second) *>
END IdentityComparisons.
