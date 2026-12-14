% Set literals deduplicate repeated elements and expose size via `card`.
enum Tag = { Red, Blue, Green };

set of Tag: tags = { Red, Blue, Red, Green };

function int: unique_tag_count(set of Tag: items) =
  card(items);

int: unique_count = unique_tag_count(tags);
constraint assert(unique_count == 3, "expected 3 unique tags");

solve satisfy;
output [
  "tags = ", show(tags), "\n",
  "unique_tag_count = ", show(unique_count), "\n"
];
