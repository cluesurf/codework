MODULE BitwiseOperators;

IMPORT Word;

CONST
  MaskA: Word.T = 2_1100;
  MaskB: Word.T = 2_1010;

VAR
  bitAnd := Word.And (MaskA, MaskB);
  bitOr := Word.Or (MaskA, MaskB);
  bitXor := Word.Xor (MaskA, MaskB);
  bitNot := Word.And (Word.Not (MaskA), 2_1111);
BEGIN
  <* ASSERT bitAnd = 8 *>
  <* ASSERT bitOr = 14 *>
  <* ASSERT bitXor = 6 *>
  <* ASSERT bitNot = 3 *>
END BitwiseOperators.
