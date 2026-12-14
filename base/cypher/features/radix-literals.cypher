WITH 42 AS decVal,
     0o52 AS octVal,
     0x2A AS hexVal
RETURN decVal, octVal, hexVal,
       (decVal = octVal AND octVal = hexVal) AS allEqual;
