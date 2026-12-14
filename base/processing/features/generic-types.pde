<T> T firstOrDefault(ArrayList<T> items, T fallback) {
  return items.isEmpty() ? fallback : items.get(0);
}

void setup() {
  ArrayList<Integer> nums = new ArrayList<Integer>();
  nums.add(10);
  nums.add(20);
  ArrayList<String> empty = new ArrayList<String>();
  println(firstOrDefault(nums, 0) + " " + firstOrDefault(empty, "none"));
  exit();
}
