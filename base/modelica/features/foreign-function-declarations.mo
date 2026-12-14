package LibcFFI
  function cAbs
    input Integer value;
    output Integer result;
    external "C" result = abs(value)
      annotation (Include = "#include <stdlib.h>");
  end cAbs;

  model TestAbs
    constant Integer fromNeg = cAbs(-42); // 42
    constant Integer fromPos = cAbs(17);  // 17
  end TestAbs;
end LibcFFI;
