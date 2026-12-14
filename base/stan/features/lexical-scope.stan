transformed data {
  int base = 10;
}

generated quantities {
  int before_shadow = 5 + base; // 15 from enclosing transformed data scope
  int shadowed_sum = 0;
  int after_shadow;
  {
    int base = 100;
    shadowed_sum = 5 + base;    // 105 inside inner lexical block
  }
  after_shadow = 5 + base;      // 15; outer lexical binding remains 10
}
