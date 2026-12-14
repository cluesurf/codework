class Box<T> {
  T value;
  Box(T value) { this.value = value; }
}

boolean sameRuntimeBox() {
  Box<Integer> intBox = new Box<Integer>(1);
  Box<String> strBox = new Box<String>("a");
  return intBox.getClass() == strBox.getClass();
}
