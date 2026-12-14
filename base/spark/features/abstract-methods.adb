procedure Abstract_Methods with SPARK_Mode => On is
   package Shapes is
      type Shape is abstract tagged null record;

      function Area (Self : Shape) return Float is abstract;
      function Summary (Self : Shape'Class) return String with
         Pre => Self.Area in 0.0 .. 1_000_000.0;

      type Rectangle is new Shape with record
         Width  : Float;
         Height : Float;
      end record;

      overriding function Area (Self : Rectangle) return Float is
         (Self.Width * Self.Height);
   end Shapes;

   package body Shapes is
      type Fixed_Area is delta 0.1 range 0.0 .. 1_000_000.0;

      function Summary (Self : Shape'Class) return String is
         Raw : constant String := Fixed_Area'Image (Fixed_Area (Self.Area));
      begin
         return "area=" & Raw (Raw'First + 1 .. Raw'Last);
      end Summary;
   end Shapes;

   Rect : constant Shapes.Rectangle := (Width => 4.0, Height => 5.0);
begin
   -- Direct instantiation of Shapes.Shape is rejected at compile time.
   pragma Assert (Rect.Summary = "area=20.0");
end Abstract_Methods;
