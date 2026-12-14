with Ada.Command_Line;
with Ada.Containers.Indefinite_Hashed_Maps;
with Ada.Containers.Vectors;
with Ada.Streams;
with Ada.Streams.Stream_IO;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Strings.Hash;
with Ada.Strings.Unbounded;
with Ada.Text_IO;

procedure Main is
   use Ada.Strings.Unbounded;
   use type Ada.Streams.Stream_Element;
   use type Ada.Streams.Stream_Element_Offset;

   function Img (Value : Long_Long_Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Long_Long_Integer'Image (Value), Ada.Strings.Left);
   end Img;

   package Word_Maps is new Ada.Containers.Indefinite_Hashed_Maps
     (Key_Type        => String,
      Element_Type    => Long_Long_Integer,
      Hash            => Ada.Strings.Hash,
      Equivalent_Keys => "=");

   type Word_Entry is record
      Word  : Unbounded_String;
      Count : Long_Long_Integer;
   end record;

   function "<" (Left, Right : Word_Entry) return Boolean is
   begin
      if Left.Count /= Right.Count then
         return Left.Count > Right.Count;
      end if;
      return To_String (Left.Word) < To_String (Right.Word);
   end "<";

   package Entry_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Natural,
      Element_Type => Word_Entry);

   package Entry_Sorting is new Entry_Vectors.Generic_Sorting ("<" => "<");

   Counts      : Word_Maps.Map;
   Total_Words : Long_Long_Integer := 0;
   Top_N       : Integer := 10;
   File        : Ada.Streams.Stream_IO.File_Type;
   Buffer      : Ada.Streams.Stream_Element_Array (1 .. 65_536);
   Last        : Ada.Streams.Stream_Element_Offset;

   Word_Buf    : String (1 .. 4_096);
   Word_Dyn    : Unbounded_String := Null_Unbounded_String;
   Word_Len    : Natural := 0;

   procedure Flush_Word is
   begin
      if Word_Len = 0 and then Length (Word_Dyn) = 0 then
         return;
      end if;
      declare
         Key : constant String :=
           (if Length (Word_Dyn) > 0
            then To_String (Word_Dyn)
            else Word_Buf (1 .. Word_Len));
         Pos : constant Word_Maps.Cursor := Counts.Find (Key);
      begin
         if Word_Maps.Has_Element (Pos) then
            Counts.Replace_Element (Pos, Word_Maps.Element (Pos) + 1);
         else
            Counts.Insert (Key, 1);
         end if;
      end;
      Total_Words := Total_Words + 1;
      Word_Len := 0;
      Word_Dyn := Null_Unbounded_String;
   end Flush_Word;

   procedure Push_Char (C : Character) is
   begin
      if Length (Word_Dyn) > 0 then
         Append (Word_Dyn, C);
      elsif Word_Len < Word_Buf'Last then
         Word_Len := Word_Len + 1;
         Word_Buf (Word_Len) := C;
      else
         Word_Dyn := To_Unbounded_String (Word_Buf (1 .. Word_Len));
         Append (Word_Dyn, C);
      end if;
   end Push_Char;

   Entries     : Entry_Vectors.Vector;
   Print_Count : Natural;
begin
   if Ada.Command_Line.Argument_Count < 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <input_file> [top_n]");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   if Ada.Command_Line.Argument_Count >= 2 then
      declare
         Parsed : constant Integer := Integer'Value (Ada.Command_Line.Argument (2));
      begin
         Top_N := (if Parsed > 0 then Parsed else 0);
      end;
   end if;

   Ada.Streams.Stream_IO.Open (File, Ada.Streams.Stream_IO.In_File, Ada.Command_Line.Argument (1));
   while not Ada.Streams.Stream_IO.End_Of_File (File) loop
      Ada.Streams.Stream_IO.Read (File, Buffer, Last);
      for I in Buffer'First .. Last loop
         declare
            B : constant Ada.Streams.Stream_Element := Buffer (I);
         begin
            if B >= 65 and then B <= 90 then
               Push_Char (Character'Val (Natural (B) + 32));
            elsif B >= 97 and then B <= 122 then
               Push_Char (Character'Val (Natural (B)));
            else
               Flush_Word;
            end if;
         end;
      end loop;
   end loop;
   Ada.Streams.Stream_IO.Close (File);
   Flush_Word;

   Entries.Reserve_Capacity (Counts.Length);
   for Cur in Counts.Iterate loop
      Entries.Append
        ((Word  => To_Unbounded_String (Word_Maps.Key (Cur)),
          Count => Word_Maps.Element (Cur)));
   end loop;

   Entry_Sorting.Sort (Entries);

   Print_Count := Natural'Min (Natural (Top_N), Natural (Entries.Length));
   if Print_Count > 0 then
      for I in 0 .. Print_Count - 1 loop
         declare
            E : constant Word_Entry := Entries.Element (I);
         begin
            Ada.Text_IO.Put_Line (To_String (E.Word) & " " & Img (E.Count));
         end;
      end loop;
   end if;

   Ada.Text_IO.Put_Line
     ("total " & Img (Total_Words) & " unique " & Img (Long_Long_Integer (Counts.Length)));
end Main;
