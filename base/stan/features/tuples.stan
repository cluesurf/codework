// Stan 2.33+ packs fixed-arity heterogeneous tuples with 1-based field projection.
functions {
  tuple(real, int) make_record(real score, int year) {
    return (score, year);
  }
}

transformed data {
  tuple(real, int) record = make_record(3.14, 1843);
  real first_field = record.1;  // 3.14
  int second_field = record.2;  // 1843
}
