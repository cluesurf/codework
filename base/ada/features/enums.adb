with Ada.Text_IO;

procedure Enums is
   type Traffic_Light is (Red, Yellow, Green);

   function Next_Light (Light : Traffic_Light) return Traffic_Light is
   begin
      case Light is
         when Red =>
            return Green;
         when Green =>
            return Yellow;
         when Yellow =>
            return Red;
      end case;
   end Next_Light;
begin
   Ada.Text_IO.Put_Line (Traffic_Light'Image (Next_Light (Red)));
   Ada.Text_IO.Put_Line (Traffic_Light'Image (Next_Light (Green)));
   Ada.Text_IO.Put_Line (Traffic_Light'Image (Next_Light (Yellow)));
end Enums;
