use List;

proc firstOrDefault(items: list(?t), fallback: t): t {
  if items.size == 0 {
    return fallback;
  }
  return items[0];
}

var nums: list(int) = [10, 20];
var emptyNames: list(string);

assert(firstOrDefault(nums, 0) == 10);
assert(firstOrDefault(emptyNames, "none") == "none");
writeln(firstOrDefault(nums, 0));
writeln(firstOrDefault(emptyNames, "none"));
