// Format deterministically with: stanc --auto-format formatter.stan
functions {
  void greet(int visitor_id) {
    if (visitor_id > 0) {
      print("Hello, Ada! #", visitor_id);
    } else {
      print("Hello, guest!");
    }
  }
}

transformed data {
  greet(1);
}
