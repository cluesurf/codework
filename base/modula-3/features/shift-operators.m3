MODULE ShiftOperators;

IMPORT Word;

VAR
  leftShift := Word.LeftShift (3, 2);
  arithmeticRight := (-16) DIV 4;
  logicalRight32 := Word.RightShift (Word.Extract (-16, 0, 32), 2);
BEGIN
  <* ASSERT leftShift = 12 *>
  <* ASSERT arithmeticRight = -4 *>
  <* ASSERT logicalRight32 = 1073741820 *>
END ShiftOperators.
