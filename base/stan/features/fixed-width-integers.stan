transformed data {
  // Stan int is a fixed 32-bit signed integer across all platforms.
  int<lower=-128, upper=127> small_signed = 127;
  int<lower=0, upper=65535> port_number = 65535;
  int max_int32 = 2147483647;
  // Values beyond 32-bit int use 64-bit IEEE-754 real (exact integer range up to 2^53).
  real large_counter = 1000000000000.0;
}
