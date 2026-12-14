local formatRow(label, value) =
  '%-6s=%.2f' % [label, value];

local formatNamed(label, value) =
  '%(label)-6s=%(value).2f' % { label: label, value: value };

{
  piRow: formatRow('pi', 3.14159),       // "pi    =3.14"
  eulerRow: formatNamed('e', 2.71828),   // "e     =2.72"
}
