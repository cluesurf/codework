DEFINE FUNCTION fn::first_even($nums: array<int>) -> int {
  FOR $n IN $nums {
    IF $n % 2 == 0 {
      RETURN $n;
    };
  };
  RETURN -1;
};

RETURN {
  found: fn::first_even([3, 7, 4, 9, 2]),
  missing: fn::first_even([1, 3, 5]),
};
