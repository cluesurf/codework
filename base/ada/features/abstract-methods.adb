with Ada.Float_Text_IO;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;

procedure Abstract_Methods is
   package Shapes is
      type Shape is abstract tagged null record;
      function Area (Self : Shape) return Float is abstract;
      function Summary (Self : Shape'Class) return String;

      type Rectangle is new Shape with record
         Width  : Float;
         Height : Float;
      end record;
      overriding function Area (Self : Rectangle) return Float;
   end Shapes;

   package body Shapes is
      function Summary (Self : Shape'Class) return String is
         Buffer : String (1 .. 16);
      begin
         Ada.Float_Text_IO.Put (To => Buffer, Item => Self.Area, Aft => 1, Exp => 0);
         return "area=" & Ada.Strings.Fixed.Trim (Buffer, Ada.Strings.Left);
      end Summary;

      overriding function Area (Self : Rectangle) return Float is
      begin
         return Self.Width * Self.Height;
      end Area;
   end Shapes;

   -- Invalid : Shapes.Shape;  -- compile error: cannot instantiate abstract type
   Rect : constant Shapes.Rectangle := (Width => 4.0, Height => 5.0);
begin
   Ada.Text_IO.Put_Line (Rect.Summary);
end Abstract_Methods;
