include "code.dfy"

method VerifySortedInsert()
{
  var sample := [1, 4, 7];
  assert IsSorted(sample);

  InsertPreservesSorted(5, sample);
  var result := InsertSorted(5, sample);
  assert IsSorted(result);
  assert result == [1, 4, 5, 7];

  InsertMembership(5, 5, sample);
  assert 5 in result;

  InsertMembership(5, 4, sample);
  assert 4 in result;
}
