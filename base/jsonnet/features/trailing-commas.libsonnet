local colors = [
  'red',
  'green',
  'blue',
];

local joinTwo(
  first,
  second,
) = first + '-' + second;

{
  count: std.length(colors),
  joined: joinTwo(
    'red',
    'blue',
  ),
}
