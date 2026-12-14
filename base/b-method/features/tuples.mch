MACHINE PairRecord
CONSTANTS entry
PROPERTIES
  entry : STRING * NAT &
  entry = ("Ada" |-> 1843)
OPERATIONS
  name, year <-- unpackEntry =
  BEGIN
    name := prj1(STRING, NAT)(entry) ||
    year := prj2(STRING, NAT)(entry)
  END
END
