MACHINE FunctionPipeline
CONSTANTS addOne, square, pipeline
PROPERTIES
  addOne = %x.(x : INT | x + 1) &
  square = %x.(x : INT | x * x) &
  pipeline = [addOne, square]
OPERATIONS
  res <-- applyAll =
  BEGIN
    LET step1 BE step1 = pipeline(1)(3) IN
      res := pipeline(2)(step1)
    END
  END
END
