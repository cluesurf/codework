with Ada.Text_IO;

procedure Interval_Arithmetic is
   type Interval is record
      Low  : Long_Float;
      High : Long_Float;
   end record
     with Dynamic_Predicate => Interval.Low <= Interval.High;

   function Outward_Low (V : Long_Float; Exact : Boolean) return Long_Float is
     (if Exact then V else Long_Float'Pred (V));

   function Outward_High (V : Long_Float; Exact : Boolean) return Long_Float is
     (if Exact then V else Long_Float'Succ (V));

   function Mul_Low (X, Y : Long_Float) return Long_Float is
     (Outward_Low (X * Y, X = 0.0 or else (X * Y) / X = Y));

   function Mul_High (X, Y : Long_Float) return Long_Float is
     (Outward_High (X * Y, X = 0.0 or else (X * Y) / X = Y));

   function "+" (L, R : Interval) return Interval is
     (Low  => Outward_Low (L.Low + R.Low, (L.Low + R.Low) - L.Low = R.Low),
      High => Outward_High (L.High + R.High, (L.High + R.High) - L.High = R.High));

   function "-" (L, R : Interval) return Interval is
     (Low  => Outward_Low (L.Low - R.High, (L.Low - R.High) + R.High = L.Low),
      High => Outward_High (L.High - R.Low, (L.High - R.Low) + R.Low = L.High));

   function "*" (L, R : Interval) return Interval is
     (Low  => Long_Float'Min
        (Long_Float'Min (Mul_Low (L.Low, R.Low), Mul_Low (L.Low, R.High)),
         Long_Float'Min (Mul_Low (L.High, R.Low), Mul_Low (L.High, R.High))),
      High => Long_Float'Max
        (Long_Float'Max (Mul_High (L.Low, R.Low), Mul_High (L.Low, R.High)),
         Long_Float'Max (Mul_High (L.High, R.Low), Mul_High (L.High, R.High))));

   A    : constant Interval := (Low => 1.0, High => 2.0);
   B    : constant Interval := (Low => 3.0, High => 4.0);
   Sum  : constant Interval := A + B;
   Expr : constant Interval := (A * B) - A;
begin
   Ada.Text_IO.Put_Line
     ("[" & Long_Float'Image (Sum.Low) & "," & Long_Float'Image (Sum.High) & "]");
   Ada.Text_IO.Put_Line
     ("[" & Long_Float'Image (Expr.Low) & "," & Long_Float'Image (Expr.High) & "]");
end Interval_Arithmetic;
