DIM SHARED BaseValue AS INTEGER
BaseValue = 10
DECLARE FUNCTION AddBase% (x AS INTEGER)
DECLARE FUNCTION Caller% ()
PRINT Caller%()
END

FUNCTION AddBase% (x AS INTEGER)
  AddBase% = x + BaseValue
END FUNCTION

FUNCTION Caller% ()
  DIM BaseValue AS INTEGER
  BaseValue = 100
  Caller% = AddBase%(5)
END FUNCTION
