predicate IsSorted(xs: seq<int>)
{
  forall i, j :: 0 <= i < j < |xs| ==> xs[i] <= xs[j]
}

function InsertSorted(x: int, xs: seq<int>): seq<int>
  decreases |xs|
{
  if |xs| == 0 then
    [x]
  else if x <= xs[0] then
    [x] + xs
  else
    [xs[0]] + InsertSorted(x, xs[1..])
}

lemma InsertPreservesSorted(x: int, xs: seq<int>)
  requires IsSorted(xs)
  ensures IsSorted(InsertSorted(x, xs))
  ensures multiset(InsertSorted(x, xs)) == multiset{x} + multiset(xs)
  decreases |xs|
{
  if |xs| == 0 {
  } else if x <= xs[0] {
  } else {
    InsertPreservesSorted(x, xs[1..]);
    var insertedTail := InsertSorted(x, xs[1..]);
    assert forall k :: 0 <= k < |insertedTail| ==> insertedTail[k] in multiset(insertedTail);
  }
}

lemma InsertMembership(x: int, y: int, xs: seq<int>)
  ensures (y in InsertSorted(x, xs)) <==> (y == x || y in xs)
  decreases |xs|
{
  if |xs| == 0 {
  } else if x <= xs[0] {
  } else {
    InsertMembership(x, y, xs[1..]);
  }
}
