with Ada.Characters.Latin_1;
with Ada.Command_Line;
with Ada.Long_Float_Text_IO;
with Ada.Numerics.Generic_Elementary_Functions;
with Ada.Streams;
with Ada.Streams.Stream_IO;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;
with Interfaces;

procedure Main is
   use type Ada.Streams.Stream_Element;
   use type Ada.Streams.Stream_Element_Offset;

   package LF_Math is new Ada.Numerics.Generic_Elementary_Functions (Long_Float);

   function Img (Value : Long_Long_Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Long_Long_Integer'Image (Value), Ada.Strings.Left);
   end Img;

   function Format_Fixed_4 (Value : Long_Float) return String is
      Buf : String (1 .. 128);
   begin
      Ada.Long_Float_Text_IO.Put (To => Buf, Item => Value, Aft => 4, Exp => 0);
      return Ada.Strings.Fixed.Trim (Buf, Ada.Strings.Left);
   end Format_Fixed_4;

   function Clamp_Int (V, Lo, Hi : Integer) return Natural is
   begin
      if V < Lo then
         return Natural (Lo);
      elsif V > Hi then
         return Natural (Hi);
      end if;
      return Natural (V);
   end Clamp_Int;

   type Byte_Array_Access is access Ada.Streams.Stream_Element_Array;
   procedure Free_Bytes is new Ada.Unchecked_Deallocation
     (Ada.Streams.Stream_Element_Array, Byte_Array_Access);

   type Float_Array is array (Natural range <>) of Long_Float;
   type Float_Array_Access is access Float_Array;
   procedure Free_Floats is new Ada.Unchecked_Deallocation (Float_Array, Float_Array_Access);

   procedure Parse_P6_Header
     (Buf        : Ada.Streams.Stream_Element_Array;
      Out_W      : out Natural;
      Out_H      : out Natural;
      Out_Offset : out Ada.Streams.Stream_Element_Offset;
      Ok         : out Boolean)
   is
      I         : Ada.Streams.Stream_Element_Offset := Buf'First;
      Tok_Count : Natural := 0;
      Tokens    : array (1 .. 4) of String (1 .. 64) := (others => (others => ' '));
      Tok_Lens  : array (1 .. 4) of Natural := (others => 0);

      function Is_Ws (B : Ada.Streams.Stream_Element) return Boolean is
      begin
         return B = 32 or else B = 9 or else B = 10 or else B = 13;
      end Is_Ws;
   begin
      Out_W := 0;
      Out_H := 0;
      Out_Offset := Buf'First;
      Ok := False;

      while Tok_Count < 4 and then I <= Buf'Last loop
         while I <= Buf'Last and then Is_Ws (Buf (I)) loop
            I := I + 1;
         end loop;
         if I <= Buf'Last and then Buf (I) = 35 then
            while I <= Buf'Last and then Buf (I) /= 10 loop
               I := I + 1;
            end loop;
         else
            declare
               Start : constant Ada.Streams.Stream_Element_Offset := I;
            begin
               while I <= Buf'Last and then not Is_Ws (Buf (I)) and then Buf (I) /= 35 loop
                  I := I + 1;
               end loop;
               if I > Start then
                  Tok_Count := Tok_Count + 1;
                  declare
                     Len : Natural := 0;
                  begin
                     for K in Start .. I - 1 loop
                        if Len < 64 then
                           Len := Len + 1;
                           Tokens (Tok_Count) (Len) := Character'Val (Natural (Buf (K)));
                        end if;
                     end loop;
                     Tok_Lens (Tok_Count) := Len;
                  end;
               end if;
            end;
         end if;
      end loop;

      if Tok_Count < 4 then
         return;
      end if;
      if Tokens (1) (1 .. Tok_Lens (1)) /= "P6" then
         return;
      end if;

      begin
         if Integer'Value (Tokens (4) (1 .. Tok_Lens (4))) /= 255 then
            return;
         end if;
         Out_W := Natural'Value (Tokens (2) (1 .. Tok_Lens (2)));
         Out_H := Natural'Value (Tokens (3) (1 .. Tok_Lens (3)));
         Out_Offset := I + 1;
         Ok := Out_W > 0 and then Out_H > 0;
      exception
         when Constraint_Error =>
            Ok := False;
      end;
   end Parse_P6_Header;

   type Task_Range is record
      Y_Start   : Natural := 0;
      Y_End     : Natural := 0;
      Local_Min : Long_Float := Long_Float'Last;
      Local_Max : Long_Float := 0.0;
   end record;

   type Range_Array is array (Natural range <>) of Task_Range;

   In_File  : Ada.Streams.Stream_IO.File_Type;
   Out_File : Ada.Streams.Stream_IO.File_Type;
   Raw      : Byte_Array_Access;
   In_W     : Natural := 0;
   In_H     : Natural := 0;
   Offset   : Ada.Streams.Stream_Element_Offset := 1;
   Hdr_Ok   : Boolean := False;
   Out_W    : Natural;
   Out_H    : Natural;
   Workers  : Natural := 1;
begin
   if Ada.Command_Line.Argument_Count < 4 then
      Ada.Text_IO.Put_Line
        (Ada.Text_IO.Standard_Error,
         "Usage: program <input_ppm> <output_pgm> <out_width> <out_height> [workers]");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Out_W := Natural'Value (Ada.Command_Line.Argument (3));
   Out_H := Natural'Value (Ada.Command_Line.Argument (4));
   if Ada.Command_Line.Argument_Count >= 5 then
      declare
         W : constant Integer := Integer'Value (Ada.Command_Line.Argument (5));
      begin
         Workers := (if W > 1 then Natural (W) else 1);
      end;
   end if;
   if Out_W = 0 or else Out_H = 0 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Invalid output dimensions");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Ada.Streams.Stream_IO.Open
     (In_File, Ada.Streams.Stream_IO.In_File, Ada.Command_Line.Argument (1));
   declare
      File_Len : constant Ada.Streams.Stream_IO.Count := Ada.Streams.Stream_IO.Size (In_File);
      Pos      : Ada.Streams.Stream_Element_Offset := 1;
      Last     : Ada.Streams.Stream_Element_Offset;
   begin
      Raw := new Ada.Streams.Stream_Element_Array (1 .. Ada.Streams.Stream_Element_Offset (File_Len));
      while Pos <= Raw'Last and then not Ada.Streams.Stream_IO.End_Of_File (In_File) loop
         Ada.Streams.Stream_IO.Read (In_File, Raw (Pos .. Raw'Last), Last);
         exit when Last < Pos;
         Pos := Last + 1;
      end loop;
   end;
   Ada.Streams.Stream_IO.Close (In_File);

   Parse_P6_Header (Raw.all, In_W, In_H, Offset, Hdr_Ok);
   if not Hdr_Ok then
      Free_Bytes (Raw);
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Invalid P6 PPM header");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   declare
      In_Count  : constant Natural := In_W * In_H;
      Out_Count : constant Natural := Out_W * Out_H;
   begin
      if Raw'Last < Offset + Ada.Streams.Stream_Element_Offset (In_Count) * 3 - 1 then
         Free_Bytes (Raw);
         Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Truncated P6 pixel payload");
         Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
         return;
      end if;

      declare
         Gray    : Float_Array_Access := new Float_Array'(0 .. In_Count - 1 => 0.0);
         Resized : Float_Array_Access := new Float_Array'(0 .. Out_Count - 1 => 0.0);
         Blurred : Float_Array_Access := new Float_Array'(0 .. Out_Count - 1 => 0.0);
         Edges   : Float_Array_Access := new Float_Array'(0 .. Out_Count - 1 => 0.0);

         Thread_Count : constant Natural := Natural'Max (1, Natural'Min (Workers, Out_H));
         Rows_Per     : constant Natural := (Out_H + Thread_Count - 1) / Thread_Count;
         Ranges       : Range_Array (0 .. Thread_Count - 1);
         Active_Tasks : Natural := 0;

         procedure Run_Resize (Idx : Natural) is
            Y_Start : constant Natural := Ranges (Idx).Y_Start;
            Y_End   : constant Natural := Ranges (Idx).Y_End;
         begin
            for Dy in Y_Start .. Y_End - 1 loop
               declare
                  Sy     : constant Long_Float :=
                    (if Out_H > 1
                     then Long_Float (Dy) * Long_Float (In_H - 1) / Long_Float (Out_H - 1)
                     else 0.0);
                  Y0     : constant Natural := Natural (Long_Float'Floor (Sy));
                  Y1     : constant Natural := Natural'Min (Y0 + 1, In_H - 1);
                  Fy     : constant Long_Float := Sy - Long_Float (Y0);
                  Row_Out : constant Natural := Dy * Out_W;
               begin
                  for Dx in 0 .. Out_W - 1 loop
                     declare
                        Sx  : constant Long_Float :=
                          (if Out_W > 1
                           then Long_Float (Dx) * Long_Float (In_W - 1) / Long_Float (Out_W - 1)
                           else 0.0);
                        X0  : constant Natural := Natural (Long_Float'Floor (Sx));
                        X1  : constant Natural := Natural'Min (X0 + 1, In_W - 1);
                        Fx  : constant Long_Float := Sx - Long_Float (X0);
                        V00 : constant Long_Float := Gray (Y0 * In_W + X0);
                        V10 : constant Long_Float := Gray (Y0 * In_W + X1);
                        V01 : constant Long_Float := Gray (Y1 * In_W + X0);
                        V11 : constant Long_Float := Gray (Y1 * In_W + X1);
                     begin
                        Resized (Row_Out + Dx) :=
                          (1.0 - Fx) * (1.0 - Fy) * V00
                          + Fx * (1.0 - Fy) * V10
                          + (1.0 - Fx) * Fy * V01
                          + Fx * Fy * V11;
                     end;
                  end loop;
               end;
            end loop;
         end Run_Resize;

         procedure Run_Blur (Idx : Natural) is
            Weights : constant array (-2 .. 2) of Long_Float := (1.0, 4.0, 6.0, 4.0, 1.0);
            Max_X   : constant Integer := Integer (Out_W) - 1;
            Max_Y   : constant Integer := Integer (Out_H) - 1;
            Y_Start : constant Natural := Ranges (Idx).Y_Start;
            Y_End   : constant Natural := Ranges (Idx).Y_End;
         begin
            for Y in Y_Start .. Y_End - 1 loop
               for X in 0 .. Out_W - 1 loop
                  declare
                     Acc : Long_Float := 0.0;
                  begin
                     for Ky in -2 .. 2 loop
                        declare
                           Sy : constant Natural := Clamp_Int (Integer (Y) + Ky, 0, Max_Y);
                           Wy : constant Long_Float := Weights (Ky);
                           Src_Row : constant Natural := Sy * Out_W;
                        begin
                           for Kx in -2 .. 2 loop
                              declare
                                 Sx : constant Natural := Clamp_Int (Integer (X) + Kx, 0, Max_X);
                              begin
                                 Acc := Acc + Resized (Src_Row + Sx) * Wy * Weights (Kx);
                              end;
                           end loop;
                        end;
                     end loop;
                     Blurred (Y * Out_W + X) := Acc / 256.0;
                  end;
               end loop;
            end loop;
         end Run_Blur;

         procedure Run_Sobel (Idx : Natural) is
            Max_X     : constant Integer := Integer (Out_W) - 1;
            Max_Y     : constant Integer := Integer (Out_H) - 1;
            Y_Start   : constant Natural := Ranges (Idx).Y_Start;
            Y_End     : constant Natural := Ranges (Idx).Y_End;
            Local_Min : Long_Float := Long_Float'Last;
            Local_Max : Long_Float := 0.0;
         begin
            for Y in Y_Start .. Y_End - 1 loop
               declare
                  Ym1 : constant Natural := Clamp_Int (Integer (Y) - 1, 0, Max_Y) * Out_W;
                  Y0  : constant Natural := Y * Out_W;
                  Yp1 : constant Natural := Clamp_Int (Integer (Y) + 1, 0, Max_Y) * Out_W;
               begin
                  for X in 0 .. Out_W - 1 loop
                     declare
                        Xm1 : constant Natural := Clamp_Int (Integer (X) - 1, 0, Max_X);
                        Xp1 : constant Natural := Clamp_Int (Integer (X) + 1, 0, Max_X);
                        Gx  : constant Long_Float :=
                          -Blurred (Ym1 + Xm1) + Blurred (Ym1 + Xp1)
                          - 2.0 * Blurred (Y0 + Xm1) + 2.0 * Blurred (Y0 + Xp1)
                          - Blurred (Yp1 + Xm1) + Blurred (Yp1 + Xp1);
                        Gy  : constant Long_Float :=
                          -Blurred (Ym1 + Xm1) - 2.0 * Blurred (Ym1 + X) - Blurred (Ym1 + Xp1)
                          + Blurred (Yp1 + Xm1) + 2.0 * Blurred (Yp1 + X) + Blurred (Yp1 + Xp1);
                        Mag : constant Long_Float := LF_Math.Sqrt (Gx * Gx + Gy * Gy);
                     begin
                        Edges (Y0 + X) := Mag;
                        if Mag < Local_Min then
                           Local_Min := Mag;
                        end if;
                        if Mag > Local_Max then
                           Local_Max := Mag;
                        end if;
                     end;
                  end loop;
               end;
            end loop;
            Ranges (Idx).Local_Min := Local_Min;
            Ranges (Idx).Local_Max := Local_Max;
         end Run_Sobel;

         Min_V    : Long_Float := Long_Float'Last;
         Max_V    : Long_Float := 0.0;
         Span     : Long_Float;
         Min_Byte : Natural := 255;
         Max_Byte : Natural := 0;
         Sum      : Long_Long_Integer := 0;
         Header   : constant String :=
           "P5" & Ada.Characters.Latin_1.LF &
           Img (Long_Long_Integer (Out_W)) & " " & Img (Long_Long_Integer (Out_H)) &
           Ada.Characters.Latin_1.LF & "255" & Ada.Characters.Latin_1.LF;
         Out_Buf  : Byte_Array_Access :=
           new Ada.Streams.Stream_Element_Array
             (1 .. Ada.Streams.Stream_Element_Offset (Header'Length + Out_Count));
      begin
         for I in 0 .. In_Count - 1 loop
            declare
               P : constant Ada.Streams.Stream_Element_Offset :=
                 Offset + Ada.Streams.Stream_Element_Offset (I) * 3;
            begin
               Gray (I) :=
                 0.299 * Long_Float (Raw (P))
                 + 0.587 * Long_Float (Raw (P + 1))
                 + 0.114 * Long_Float (Raw (P + 2));
            end;
         end loop;
         Free_Bytes (Raw);

         for I in 0 .. Thread_Count - 1 loop
            declare
               Y_Start : constant Natural := I * Rows_Per;
               Y_End   : Natural;
            begin
               exit when Y_Start >= Out_H;
               Y_End := Natural'Min (Y_Start + Rows_Per, Out_H);
               Ranges (Active_Tasks).Y_Start := Y_Start;
               Ranges (Active_Tasks).Y_End := Y_End;
               Active_Tasks := Active_Tasks + 1;
            end;
         end loop;

         if Active_Tasks <= 1 then
            Run_Resize (0);
            Run_Blur (0);
            Run_Sobel (0);
         else
            declare
               protected Queue_Resize is
                  procedure Next (Idx : out Natural; Has_More : out Boolean);
               private
                  Cursor : Natural := 0;
               end Queue_Resize;

               protected body Queue_Resize is
                  procedure Next (Idx : out Natural; Has_More : out Boolean) is
                  begin
                     if Cursor < Active_Tasks then
                        Idx := Cursor;
                        Cursor := Cursor + 1;
                        Has_More := True;
                     else
                        Idx := 0;
                        Has_More := False;
                     end if;
                  end Next;
               end Queue_Resize;

               task type Resize_Worker;
               task body Resize_Worker is
                  Idx      : Natural;
                  Has_More : Boolean;
               begin
                  loop
                     Queue_Resize.Next (Idx, Has_More);
                     exit when not Has_More;
                     Run_Resize (Idx);
                  end loop;
               end Resize_Worker;

               R_Tasks : array (1 .. Active_Tasks) of Resize_Worker;
               pragma Unreferenced (R_Tasks);
            begin
               null;
            end;

            declare
               protected Queue_Blur is
                  procedure Next (Idx : out Natural; Has_More : out Boolean);
               private
                  Cursor : Natural := 0;
               end Queue_Blur;

               protected body Queue_Blur is
                  procedure Next (Idx : out Natural; Has_More : out Boolean) is
                  begin
                     if Cursor < Active_Tasks then
                        Idx := Cursor;
                        Cursor := Cursor + 1;
                        Has_More := True;
                     else
                        Idx := 0;
                        Has_More := False;
                     end if;
                  end Next;
               end Queue_Blur;

               task type Blur_Worker;
               task body Blur_Worker is
                  Idx      : Natural;
                  Has_More : Boolean;
               begin
                  loop
                     Queue_Blur.Next (Idx, Has_More);
                     exit when not Has_More;
                     Run_Blur (Idx);
                  end loop;
               end Blur_Worker;

               B_Tasks : array (1 .. Active_Tasks) of Blur_Worker;
               pragma Unreferenced (B_Tasks);
            begin
               null;
            end;

            declare
               protected Queue_Sobel is
                  procedure Next (Idx : out Natural; Has_More : out Boolean);
               private
                  Cursor : Natural := 0;
               end Queue_Sobel;

               protected body Queue_Sobel is
                  procedure Next (Idx : out Natural; Has_More : out Boolean) is
                  begin
                     if Cursor < Active_Tasks then
                        Idx := Cursor;
                        Cursor := Cursor + 1;
                        Has_More := True;
                     else
                        Idx := 0;
                        Has_More := False;
                     end if;
                  end Next;
               end Queue_Sobel;

               task type Sobel_Worker;
               task body Sobel_Worker is
                  Idx      : Natural;
                  Has_More : Boolean;
               begin
                  loop
                     Queue_Sobel.Next (Idx, Has_More);
                     exit when not Has_More;
                     Run_Sobel (Idx);
                  end loop;
               end Sobel_Worker;

               S_Tasks : array (1 .. Active_Tasks) of Sobel_Worker;
               pragma Unreferenced (S_Tasks);
            begin
               null;
            end;
         end if;

         for I in 0 .. Active_Tasks - 1 loop
            if Ranges (I).Local_Min < Min_V then
               Min_V := Ranges (I).Local_Min;
            end if;
            if Ranges (I).Local_Max > Max_V then
               Max_V := Ranges (I).Local_Max;
            end if;
         end loop;

         for I in Header'Range loop
            Out_Buf (Ada.Streams.Stream_Element_Offset (I - Header'First + 1)) :=
              Ada.Streams.Stream_Element (Character'Pos (Header (I)));
         end loop;

         Span := Max_V - Min_V;
         for I in 0 .. Out_Count - 1 loop
            declare
               Val : Natural := 0;
            begin
               if Span >= 1.0e-12 then
                  declare
                     Scaled : constant Integer :=
                       Integer (Long_Float'Floor (((Edges (I) - Min_V) * 255.0) / Span + 0.5));
                  begin
                     Val := Clamp_Int (Scaled, 0, 255);
                  end;
               end if;
               Out_Buf (Ada.Streams.Stream_Element_Offset (Header'Length + I + 1)) :=
                 Ada.Streams.Stream_Element (Val);
               if Val < Min_Byte then
                  Min_Byte := Val;
               end if;
               if Val > Max_Byte then
                  Max_Byte := Val;
               end if;
               Sum := Sum + Long_Long_Integer (Val);
            end;
         end loop;

         Ada.Streams.Stream_IO.Create
           (Out_File, Ada.Streams.Stream_IO.Out_File, Ada.Command_Line.Argument (2));
         Ada.Streams.Stream_IO.Write (Out_File, Out_Buf.all);
         Ada.Streams.Stream_IO.Close (Out_File);

         declare
            Mean : constant Long_Float := Long_Float (Sum) / Long_Float (Out_Count);
         begin
            Ada.Text_IO.Put_Line
              ("dimensions " & Img (Long_Long_Integer (Out_W)) & "x" & Img (Long_Long_Integer (Out_H)) &
               " min " & Img (Long_Long_Integer (Min_Byte)) &
               " max " & Img (Long_Long_Integer (Max_Byte)) &
               " mean " & Format_Fixed_4 (Mean) &
               " sum " & Img (Sum));
         end;

         Free_Bytes (Out_Buf);
         Free_Floats (Gray);
         Free_Floats (Resized);
         Free_Floats (Blurred);
         Free_Floats (Edges);
      end;
   end;
end Main;
