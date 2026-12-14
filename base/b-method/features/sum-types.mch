MACHINE Shapes
SETS ShapeTag = { Circle, Rectangle }
DEFINITIONS
  Shape == struct(tag : ShapeTag, radius : REAL, width : REAL, height : REAL)
OPERATIONS
  res <-- area(s) =
  PRE s : Shape
  THEN
    IF s'tag = Circle THEN
      res := 3.14159265 * s'radius * s'radius
    ELSE
      res := s'width * s'height
    END
  END
END
