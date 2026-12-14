package FixedWidthIntegers
  type Int8 = Integer(min = -128, max = 127);
  type UInt16 = Integer(min = 0, max = 65535);
  type Int64 = Real(min = -9.223372036854776e18, max = 9.223372036854776e18);

  model WidthReport
    constant Int8 small = 127;
    constant UInt16 port = 65535;
    constant Int64 counter = 1.0e12;
    constant Integer byteSizes[3] = {1, 2, 8};
  end WidthReport;
end FixedWidthIntegers;
