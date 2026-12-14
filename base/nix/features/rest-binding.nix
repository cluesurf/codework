let
  split =
    items:
    {
      head = builtins.head items;
      tail = builtins.tail items;
    };
  extractRest =
    { head, ... }@all:
    {
      inherit head;
      rest = builtins.removeAttrs all [ "head" ];
    };
  four = split [ 10 20 30 40 ];
  single = split [ 7 ];
  attrSplit = extractRest { head = 10; second = 20; third = 30; };
in
assert four.head == 10 && four.tail == [ 20 30 40 ];
assert single.head == 7 && single.tail == [ ];
assert attrSplit.rest == { second = 20; third = 30; };
{
  inherit four single attrSplit;
}
