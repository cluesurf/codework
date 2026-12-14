MODULE Constructors;

(* Modula-3 uses explicit `init` methods rather than implicit constructors. *)
EXCEPTION
  InvalidDimensions;

TYPE
  Rectangle = OBJECT
    width: INTEGER;
    height: INTEGER;
    area: INTEGER;
  METHODS
    init (width, height: INTEGER): Rectangle RAISES {InvalidDimensions} := Init;
  END;

PROCEDURE Init (
  self: Rectangle;
  width, height: INTEGER
): Rectangle RAISES {InvalidDimensions} =
BEGIN
  IF (width <= 0) OR (height <= 0) THEN
    RAISE InvalidDimensions;
  END;
  self.width := width;
  self.height := height;
  self.area := width * height;
  RETURN self;
END Init;

VAR
  rectangle: Rectangle;
  rejected: BOOLEAN := FALSE;
BEGIN
  TRY
    rectangle := NEW (Rectangle).init (3, 6);
    EVAL NEW (Rectangle).init (-1, 4);
  EXCEPT
  | InvalidDimensions => rejected := TRUE;
  END;
  <* ASSERT (rectangle.area = 18) AND rejected *>
END Constructors.
