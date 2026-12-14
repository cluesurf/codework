LET $address = "Line 1
Line 2";

RETURN {
  text: $address,
  lines: string::split($address, "\n"),
};
