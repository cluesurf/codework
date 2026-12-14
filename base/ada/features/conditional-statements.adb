with Ada.Containers.Indefinite_Vectors;
with Ada.Text_IO;

procedure Conditional_Statements is
   package String_Vectors is new Ada.Containers.Indefinite_Vectors
     (Index_Type   => Natural,
      Element_Type => String);

   procedure Record_Sign (N : Integer; Log : in out String_Vectors.Vector) is
   begin
      if N > 0 then
         Log.Append ("pos");
      elsif N = 0 then
         Log.Append ("zero");
      else
         Log.Append ("neg");
      end if;
   end Record_Sign;

   Log : String_Vectors.Vector;
begin
   Record_Sign (4, Log);
   Record_Sign (0, Log);
   Record_Sign (-9, Log);
   for Entry_Text of Log loop
      Ada.Text_IO.Put_Line (Entry_Text);
   end loop;
end Conditional_Statements;
