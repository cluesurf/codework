LET $tags = <set<string>>["red", "blue", "red", "green"];

RETURN {
  members: $tags,
  size: array::len($tags),
};
