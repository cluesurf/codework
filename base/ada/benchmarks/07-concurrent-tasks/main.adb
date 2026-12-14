with Ada.Characters.Latin_1;
with Ada.Command_Line;
with Ada.Containers.Vectors;
with Ada.Real_Time;
with Ada.Streams;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;
with Ada.Text_IO;
with GNAT.Sockets;

procedure Main is
   use Ada.Real_Time;
   use Ada.Strings.Unbounded;
   use type Ada.Streams.Stream_Element_Offset;

   function Img (Value : Long_Long_Integer) return String is
   begin
      return Ada.Strings.Fixed.Trim (Long_Long_Integer'Image (Value), Ada.Strings.Left);
   end Img;

   type Job_Spec is record
      Id         : Unbounded_String;
      Timeout_Ms : Long_Long_Integer;
   end record;

   type Outcome_Kind is (Outcome_Ok, Outcome_Http_Error, Outcome_Timeout);

   type Job_Result is record
      Id     : Unbounded_String;
      Kind   : Outcome_Kind := Outcome_Timeout;
      Detail : Long_Long_Integer := 0;
   end record;

   package Job_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Natural,
      Element_Type => Job_Spec);

   package Result_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Natural,
      Element_Type => Job_Result);

   function "<" (Left, Right : Job_Result) return Boolean is
   begin
      return To_String (Left.Id) < To_String (Right.Id);
   end "<";

   package Result_Sorting is new Result_Vectors.Generic_Sorting ("<" => "<");

   function Is_Space (C : Character) return Boolean is
   begin
      return C = ' '
        or else C = Ada.Characters.Latin_1.HT
        or else C = Ada.Characters.Latin_1.CR
        or else C = Ada.Characters.Latin_1.LF;
   end Is_Space;

   function Trim_WS (S : String) return String is
      First : Integer := S'First;
      Last  : Integer := S'Last;
   begin
      while First <= Last and then Is_Space (S (First)) loop
         First := First + 1;
      end loop;
      while Last >= First and then Is_Space (S (Last)) loop
         Last := Last - 1;
      end loop;
      if First > Last then
         return "";
      end if;
      return S (First .. Last);
   end Trim_WS;

   function To_Lower (S : String) return String is
      Out_Str : String := S;
   begin
      for I in Out_Str'Range loop
         if Out_Str (I) in 'A' .. 'Z' then
            Out_Str (I) := Character'Val (Character'Pos (Out_Str (I)) + 32);
         end if;
      end loop;
      return Out_Str;
   end To_Lower;

   function Percent_Encode (S : String) return String is
      Hex : constant String := "0123456789ABCDEF";
      Res : Unbounded_String := Null_Unbounded_String;
   begin
      for I in S'Range loop
         declare
            C : constant Character := S (I);
            B : constant Natural := Character'Pos (C);
         begin
            if (C in 'A' .. 'Z')
              or else (C in 'a' .. 'z')
              or else (C in '0' .. '9')
              or else C = '-'
              or else C = '_'
              or else C = '.'
              or else C = '~'
            then
               Append (Res, C);
            else
               Append (Res, '%');
               Append (Res, Hex ((B / 16) + 1));
               Append (Res, Hex ((B mod 16) + 1));
            end if;
         end;
      end loop;
      return To_String (Res);
   end Percent_Encode;

   function Decode_Chunked (Raw : String; Ok : out Boolean) return String is
      Pos : Integer := Raw'First;
      Out_Buf : Unbounded_String := Null_Unbounded_String;
   begin
      Ok := True;
      while Pos <= Raw'Last loop
         declare
            Crlf  : Integer := Pos;
            Found : Boolean := False;
         begin
            while Crlf + 1 <= Raw'Last loop
               if Raw (Crlf) = Ada.Characters.Latin_1.CR
                 and then Raw (Crlf + 1) = Ada.Characters.Latin_1.LF
               then
                  Found := True;
                  exit;
               end if;
               Crlf := Crlf + 1;
            end loop;
            if not Found then
               Ok := False;
               return "";
            end if;

            declare
               Hex_Line   : constant String := Raw (Pos .. Crlf - 1);
               Semi       : constant Natural := Ada.Strings.Fixed.Index (Hex_Line, ";");
               Size_Slice : constant String :=
                 Trim_WS (if Semi > 0 then Hex_Line (Hex_Line'First .. Semi - 1) else Hex_Line);
               Chunk_Size : Natural := 0;
            begin
               if Size_Slice'Length = 0 then
                  Ok := False;
                  return "";
               end if;
               for J in Size_Slice'Range loop
                  declare
                     C : constant Character := Size_Slice (J);
                     D : Natural;
                  begin
                     if C in '0' .. '9' then
                        D := Character'Pos (C) - Character'Pos ('0');
                     elsif C in 'a' .. 'f' then
                        D := Character'Pos (C) - Character'Pos ('a') + 10;
                     elsif C in 'A' .. 'F' then
                        D := Character'Pos (C) - Character'Pos ('A') + 10;
                     else
                        Ok := False;
                        return "";
                     end if;
                     Chunk_Size := Chunk_Size * 16 + D;
                  end;
               end loop;

               Pos := Crlf + 2;
               if Chunk_Size = 0 then
                  return To_String (Out_Buf);
               end if;
               if Pos + Chunk_Size - 1 > Raw'Last then
                  Ok := False;
                  return "";
               end if;
               Append (Out_Buf, Raw (Pos .. Pos + Chunk_Size - 1));
               Pos := Pos + Chunk_Size;
               if Pos + 1 <= Raw'Last
                 and then Raw (Pos) = Ada.Characters.Latin_1.CR
                 and then Raw (Pos + 1) = Ada.Characters.Latin_1.LF
               then
                  Pos := Pos + 2;
               end if;
            end;
         end;
      end loop;
      return To_String (Out_Buf);
   end Decode_Chunked;

   procedure Parse_Base_Url
     (Base_Url    : String;
      Host        : out Unbounded_String;
      Port        : out GNAT.Sockets.Port_Type;
      Base_Path   : out Unbounded_String;
      Host_Header : out Unbounded_String)
   is
      Start : Integer := Base_Url'First;
      Slash : Natural;
      Auth  : Unbounded_String;
      Colon : Natural;
   begin
      if Base_Url'Length >= 7 and then Base_Url (Start .. Start + 6) = "http://" then
         Start := Start + 7;
      end if;
      Slash := Ada.Strings.Fixed.Index (Base_Url (Start .. Base_Url'Last), "/");
      if Slash > 0 then
         Auth := To_Unbounded_String (Base_Url (Start .. Slash - 1));
         declare
            Path_Str : String := Base_Url (Slash .. Base_Url'Last);
            End_Idx  : Integer := Path_Str'Last;
         begin
            while End_Idx >= Path_Str'First and then Path_Str (End_Idx) = '/' loop
               End_Idx := End_Idx - 1;
            end loop;
            if End_Idx >= Path_Str'First then
               Base_Path := To_Unbounded_String (Path_Str (Path_Str'First .. End_Idx));
            else
               Base_Path := Null_Unbounded_String;
            end if;
         end;
      else
         Auth := To_Unbounded_String (Base_Url (Start .. Base_Url'Last));
         Base_Path := Null_Unbounded_String;
      end if;

      declare
         Auth_Str : constant String := To_String (Auth);
      begin
         Colon := Ada.Strings.Fixed.Index (Auth_Str, ":");
         if Colon > 0 then
            Host := To_Unbounded_String (Auth_Str (Auth_Str'First .. Colon - 1));
            Port := GNAT.Sockets.Port_Type'Value (Auth_Str (Colon + 1 .. Auth_Str'Last));
            Host_Header := Auth;
         else
            Host := Auth;
            Port := 80;
            Host_Header := To_Unbounded_String (Auth_Str & ":80");
         end if;
      end;
   end Parse_Base_Url;

   function Execute_Job
     (Job         : Job_Spec;
      Server_Addr : GNAT.Sockets.Sock_Addr_Type;
      Host_Header : String;
      Base_Path   : String) return Job_Result
   is
      Res      : Job_Result := (Id => Job.Id, Kind => Outcome_Timeout, Detail => 0);
      Timeout  : constant Long_Long_Integer := (if Job.Timeout_Ms > 1 then Job.Timeout_Ms else 1);
      Deadline : constant Time := Clock + Milliseconds (Integer (Timeout));
      Sock     : GNAT.Sockets.Socket_Type := GNAT.Sockets.No_Socket;
      Created  : Boolean := False;

      function Remaining_Timeout return Duration is
         Now : constant Time := Clock;
         D   : Duration;
      begin
         if Now >= Deadline then
            return 0.0;
         end if;
         D := To_Duration (Deadline - Now);
         if D < 0.001 then
            return 0.001;
         end if;
         return D;
      end Remaining_Timeout;

      Request_Str : constant String :=
        "GET " & Base_Path & "/job/" & Percent_Encode (To_String (Job.Id)) &
        " HTTP/1.1" & Ada.Characters.Latin_1.CR & Ada.Characters.Latin_1.LF &
        "Host: " & Host_Header & Ada.Characters.Latin_1.CR & Ada.Characters.Latin_1.LF &
        "Connection: close" & Ada.Characters.Latin_1.CR & Ada.Characters.Latin_1.LF &
        Ada.Characters.Latin_1.CR & Ada.Characters.Latin_1.LF;

      Req_Bytes : Ada.Streams.Stream_Element_Array (1 .. Request_Str'Length);
      Sent      : Ada.Streams.Stream_Element_Offset := 0;
      Last      : Ada.Streams.Stream_Element_Offset;
      Resp_Buf  : Unbounded_String := Null_Unbounded_String;
      Recv_Arr  : Ada.Streams.Stream_Element_Array (1 .. 4096);
      Rem_Dur   : Duration;
   begin
      for I in Request_Str'Range loop
         Req_Bytes (Ada.Streams.Stream_Element_Offset (I - Request_Str'First + 1)) :=
           Ada.Streams.Stream_Element (Character'Pos (Request_Str (I)));
      end loop;

      GNAT.Sockets.Create_Socket (Sock);
      Created := True;

      Rem_Dur := Remaining_Timeout;
      if Rem_Dur <= 0.0 then
         GNAT.Sockets.Close_Socket (Sock);
         return Res;
      end if;

      GNAT.Sockets.Set_Socket_Option
        (Sock, GNAT.Sockets.Socket_Level, (Name => GNAT.Sockets.Send_Timeout, Timeout => Rem_Dur));
      GNAT.Sockets.Set_Socket_Option
        (Sock, GNAT.Sockets.Socket_Level, (Name => GNAT.Sockets.Receive_Timeout, Timeout => Rem_Dur));

      declare
         Addr_Copy : GNAT.Sockets.Sock_Addr_Type := Server_Addr;
      begin
         GNAT.Sockets.Connect_Socket (Sock, Addr_Copy);
      end;

      while Sent < Req_Bytes'Last loop
         Rem_Dur := Remaining_Timeout;
         if Rem_Dur <= 0.0 then
            GNAT.Sockets.Close_Socket (Sock);
            return Res;
         end if;
         GNAT.Sockets.Set_Socket_Option
           (Sock, GNAT.Sockets.Socket_Level, (Name => GNAT.Sockets.Send_Timeout, Timeout => Rem_Dur));
         GNAT.Sockets.Send_Socket (Sock, Req_Bytes (Sent + 1 .. Req_Bytes'Last), Last);
         exit when Last < Sent + 1;
         Sent := Last;
      end loop;

      if Sent < Req_Bytes'Last then
         GNAT.Sockets.Close_Socket (Sock);
         return Res;
      end if;

      loop
         Rem_Dur := Remaining_Timeout;
         if Rem_Dur <= 0.0 then
            GNAT.Sockets.Close_Socket (Sock);
            return Res;
         end if;
         GNAT.Sockets.Set_Socket_Option
           (Sock, GNAT.Sockets.Socket_Level, (Name => GNAT.Sockets.Receive_Timeout, Timeout => Rem_Dur));
         GNAT.Sockets.Receive_Socket (Sock, Recv_Arr, Last);
         exit when Last < Recv_Arr'First;
         declare
            Chunk : String (1 .. Natural (Last));
         begin
            for I in 1 .. Last loop
               Chunk (Natural (I)) := Character'Val (Natural (Recv_Arr (I)));
            end loop;
            Append (Resp_Buf, Chunk);
         end;
      end loop;

      GNAT.Sockets.Close_Socket (Sock);
      Created := False;

      declare
         Resp_Str   : constant String := To_String (Resp_Buf);
         Sep        : Natural := 0;
         Body_Start : Natural := 0;
      begin
         Sep := Ada.Strings.Fixed.Index
           (Resp_Str,
            Ada.Characters.Latin_1.CR & Ada.Characters.Latin_1.LF &
            Ada.Characters.Latin_1.CR & Ada.Characters.Latin_1.LF);
         if Sep > 0 then
            Body_Start := Sep + 4;
         else
            Sep := Ada.Strings.Fixed.Index (Resp_Str, "" & Ada.Characters.Latin_1.LF & Ada.Characters.Latin_1.LF);
            if Sep > 0 then
               Body_Start := Sep + 2;
            end if;
         end if;
         if Sep = 0 then
            return Res;
         end if;

         declare
            Headers     : constant String := Resp_Str (Resp_Str'First .. Sep - 1);
            First_Nl    : constant Natural := Ada.Strings.Fixed.Index (Headers, "" & Ada.Characters.Latin_1.LF);
            Status_Line : constant String :=
              Trim_WS (if First_Nl > 0 then Headers (Headers'First .. First_Nl - 1) else Headers);
            Sp1         : constant Natural := Ada.Strings.Fixed.Index (Status_Line, " ");
            Status_Code : Long_Long_Integer := 0;
         begin
            if Sp1 = 0 then
               return Res;
            end if;
            declare
               Rest : constant String := Trim_WS (Status_Line (Sp1 + 1 .. Status_Line'Last));
               Sp2  : constant Natural := Ada.Strings.Fixed.Index (Rest, " ");
               Code_Tok : constant String := (if Sp2 > 0 then Rest (Rest'First .. Sp2 - 1) else Rest);
            begin
               Status_Code := Long_Long_Integer'Value (Code_Tok);
            exception
               when Constraint_Error =>
                  return Res;
            end;

            if Status_Code /= 200 then
               Res.Kind := Outcome_Http_Error;
               Res.Detail := Status_Code;
               return Res;
            end if;

            declare
               Lower_Hdr  : constant String := To_Lower (Headers);
               Is_Chunked : constant Boolean :=
                 Ada.Strings.Fixed.Index (Lower_Hdr, "transfer-encoding:") > 0
                 and then Ada.Strings.Fixed.Index (Lower_Hdr, "chunked") > 0;
               Raw_Body   : constant String :=
                 (if Body_Start <= Resp_Str'Last then Resp_Str (Body_Start .. Resp_Str'Last) else "");
               Chunk_Ok   : Boolean := True;
               Final_Body : constant String :=
                 (if Is_Chunked then Decode_Chunked (Raw_Body, Chunk_Ok) else Raw_Body);
               Trimmed    : constant String := Trim_WS (Final_Body);
            begin
               if not Chunk_Ok or else Trimmed'Length = 0 then
                  return Res;
               end if;
               Res.Detail := Long_Long_Integer'Value (Trimmed);
               Res.Kind := Outcome_Ok;
               return Res;
            exception
               when Constraint_Error =>
                  return Res;
            end;
         end;
      end;
   exception
      when GNAT.Sockets.Socket_Error | Constraint_Error =>
         if Created then
            begin
               GNAT.Sockets.Close_Socket (Sock);
            exception
               when GNAT.Sockets.Socket_Error => null;
            end;
         end if;
         return Res;
   end Execute_Job;

   Jobs        : Job_Vectors.Vector;
   Host_Str    : Unbounded_String;
   Port_Num    : GNAT.Sockets.Port_Type;
   Base_Path   : Unbounded_String;
   Host_Header : Unbounded_String;
   Server_Addr : GNAT.Sockets.Sock_Addr_Type;
   Concurrency : Natural := 4;
   File        : Ada.Text_IO.File_Type;
begin
   if Ada.Command_Line.Argument_Count < 3 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <base_url> <jobs_file> <concurrency>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   declare
      Parsed : constant Integer := Integer'Value (Ada.Command_Line.Argument (3));
   begin
      Concurrency := (if Parsed > 1 then Natural (Parsed) else 1);
   end;

   Parse_Base_Url (Ada.Command_Line.Argument (1), Host_Str, Port_Num, Base_Path, Host_Header);

   GNAT.Sockets.Initialize;
   begin
      Server_Addr.Addr := GNAT.Sockets.Inet_Addr (To_String (Host_Str));
   exception
      when GNAT.Sockets.Host_Error =>
         Server_Addr.Addr := GNAT.Sockets.Addresses (GNAT.Sockets.Get_Host_By_Name (To_String (Host_Str)), 1);
   end;
   Server_Addr.Port := Port_Num;

   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, Ada.Command_Line.Argument (2));
   while not Ada.Text_IO.End_Of_File (File) loop
      declare
         Line : constant String := Trim_WS (Ada.Text_IO.Get_Line (File));
      begin
         if Line'Length > 0 and then Line (Line'First) /= '#' then
            declare
               Sep : Integer := Line'First;
            begin
               while Sep <= Line'Last and then not Is_Space (Line (Sep)) loop
                  Sep := Sep + 1;
               end loop;
               if Sep <= Line'Last then
                  declare
                     Job_Id : constant String := Line (Line'First .. Sep - 1);
                     Rest   : constant String := Trim_WS (Line (Sep .. Line'Last));
                  begin
                     if Rest'Length > 0 then
                        Jobs.Append
                          ((Id         => To_Unbounded_String (Job_Id),
                            Timeout_Ms => Long_Long_Integer'Value (Rest)));
                     end if;
                  end;
               end if;
            end;
         end if;
      end;
   end loop;
   Ada.Text_IO.Close (File);

   declare
      Job_Count : constant Natural := Natural (Jobs.Length);
      Results   : Result_Vectors.Vector;
   begin
      if Job_Count > 0 then
         for I in 0 .. Job_Count - 1 loop
            Results.Append ((Id => Jobs.Element (I).Id, Kind => Outcome_Timeout, Detail => 0));
         end loop;

         declare
            Worker_Count : constant Natural := Natural'Min (Concurrency, Job_Count);
            Host_Hdr     : constant String := To_String (Host_Header);
            Path_Prefix  : constant String := To_String (Base_Path);

            protected Work_Queue is
               procedure Next_Job (Index : out Natural; Has_More : out Boolean);
               procedure Store_Result (Index : Natural; Result : Job_Result);
               function Snapshot return Result_Vectors.Vector;
            private
               Cursor : Natural := 0;
               Out_Vec : Result_Vectors.Vector := Results;
            end Work_Queue;

            protected body Work_Queue is
               procedure Next_Job (Index : out Natural; Has_More : out Boolean) is
               begin
                  if Cursor < Job_Count then
                     Index := Cursor;
                     Cursor := Cursor + 1;
                     Has_More := True;
                  else
                     Index := 0;
                     Has_More := False;
                  end if;
               end Next_Job;

               procedure Store_Result (Index : Natural; Result : Job_Result) is
               begin
                  Out_Vec.Replace_Element (Index, Result);
               end Store_Result;

               function Snapshot return Result_Vectors.Vector is
               begin
                  return Out_Vec;
               end Snapshot;
            end Work_Queue;

            task type Worker;
            task body Worker is
               Idx      : Natural;
               Has_More : Boolean;
               Res      : Job_Result;
            begin
               loop
                  Work_Queue.Next_Job (Idx, Has_More);
                  exit when not Has_More;
                  Res := Execute_Job (Jobs.Element (Idx), Server_Addr, Host_Hdr, Path_Prefix);
                  Work_Queue.Store_Result (Idx, Res);
               end loop;
            end Worker;

            Workers : array (1 .. Worker_Count) of Worker;
            pragma Unreferenced (Workers);
         begin
            null;
            Results := Work_Queue.Snapshot;
         end;

         Result_Sorting.Sort (Results);
      end if;

      declare
         Completed : Long_Long_Integer := 0;
         Failed    : Long_Long_Integer := 0;
         Checksum  : Long_Long_Integer := 0;
      begin
         if Job_Count > 0 then
            for I in 0 .. Job_Count - 1 loop
               declare
                  R : constant Job_Result := Results.Element (I);
               begin
                  case R.Kind is
                     when Outcome_Ok =>
                        Completed := Completed + 1;
                        Checksum := Checksum + R.Detail;
                        Ada.Text_IO.Put_Line (To_String (R.Id) & " ok " & Img (R.Detail));
                     when Outcome_Http_Error =>
                        Failed := Failed + 1;
                        Ada.Text_IO.Put_Line (To_String (R.Id) & " http_error " & Img (R.Detail));
                     when Outcome_Timeout =>
                        Failed := Failed + 1;
                        Ada.Text_IO.Put_Line (To_String (R.Id) & " timeout");
                  end case;
               end;
            end loop;
         end if;
         Ada.Text_IO.Put_Line
           ("completed " & Img (Completed) & " failed " & Img (Failed) & " checksum " & Img (Checksum));
      end;
   end;

   GNAT.Sockets.Finalize;
end Main;
