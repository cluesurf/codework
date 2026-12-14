LET $temp = 22;
LET $tier = IF $temp >= 30 {
  "hot"
} ELSE IF $temp >= 15 {
  "mild"
} ELSE {
  "cold"
};

RETURN $tier;
