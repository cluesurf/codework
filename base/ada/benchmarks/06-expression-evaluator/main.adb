with Ada.Characters.Latin_1;
with Ada.Command_Line;
with Ada.Containers.Indefinite_Vectors;
with Ada.Containers.Vectors;
with Ada.Long_Float_Text_IO;
with Ada.Numerics;
with Ada.Numerics.Generic_Elementary_Functions;
with Ada.Strings;
with Ada.Strings.Fixed;
with Ada.Strings.Unbounded;
with Ada.Text_IO;
with Ada.Unchecked_Deallocation;

procedure Main is
   use Ada.Strings.Unbounded;

   package LF_Math is new Ada.Numerics.Generic_Elementary_Functions (Long_Float);

   type Expr_Kind is (Expr_Num, Expr_Var, Expr_Neg, Expr_Bin, Expr_Let, Expr_Call);
   type Bin_Op is (Op_Add, Op_Sub, Op_Mul, Op_Div);
   type Eval_Error is
     (Err_None, Err_Syntax, Err_Unbound_Var, Err_Unknown_Fn, Err_Arity, Err_Div_Zero);

   function Error_Tag (Err : Eval_Error) return String is
   begin
      case Err is
         when Err_Syntax      => return "syntax_error";
         when Err_Unbound_Var => return "unbound_variable";
         when Err_Unknown_Fn  => return "unknown_function";
         when Err_Arity       => return "arity_mismatch";
         when Err_Div_Zero    => return "division_by_zero";
         when Err_None        => return "syntax_error";
      end case;
   end Error_Tag;

   function Format_Fixed (Value : Long_Float) return String is
      Buf : String (1 .. 128);
   begin
      Ada.Long_Float_Text_IO.Put (To => Buf, Item => Value, Aft => 6, Exp => 0);
      return Ada.Strings.Fixed.Trim (Buf, Ada.Strings.Left);
   end Format_Fixed;

   type Expr_Node;
   type Expr_Access is access Expr_Node;

   package Expr_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Natural,
      Element_Type => Expr_Access);

   type Expr_Node is record
      Kind  : Expr_Kind := Expr_Num;
      Num   : Long_Float := 0.0;
      Name  : Unbounded_String := Null_Unbounded_String;
      Op    : Bin_Op := Op_Add;
      Left  : Expr_Access := null;
      Right : Expr_Access := null;
      Args  : Expr_Vectors.Vector;
   end record;

   procedure Deallocate_Expr is new Ada.Unchecked_Deallocation (Expr_Node, Expr_Access);

   procedure Free_Expr (E : in out Expr_Access) is
   begin
      if E = null then
         return;
      end if;
      Free_Expr (E.Left);
      Free_Expr (E.Right);
      if Natural (E.Args.Length) > 0 then
         for I in 0 .. Natural (E.Args.Length) - 1 loop
            declare
               Child : Expr_Access := E.Args.Element (I);
            begin
               Free_Expr (Child);
            end;
         end loop;
      end if;
      E.Args.Clear;
      Deallocate_Expr (E);
   end Free_Expr;

   package String_Vectors is new Ada.Containers.Indefinite_Vectors
     (Index_Type   => Natural,
      Element_Type => String);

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

   function Is_Ident (Tok : String) return Boolean is
   begin
      if Tok'Length = 0 then
         return False;
      end if;
      declare
         First : constant Character := Tok (Tok'First);
      begin
         if not ((First in 'A' .. 'Z') or else (First in 'a' .. 'z') or else First = '_') then
            return False;
         end if;
      end;
      for I in Tok'First + 1 .. Tok'Last loop
         declare
            C : constant Character := Tok (I);
         begin
            if not ((C in 'A' .. 'Z')
                    or else (C in 'a' .. 'z')
                    or else (C in '0' .. '9')
                    or else C = '_')
            then
               return False;
            end if;
         end;
      end loop;
      return True;
   end Is_Ident;

   function Is_Number (Tok : String) return Boolean is
      I           : Integer := Tok'First;
      Int_Digits  : Natural := 0;
      Frac_Digits : Natural := 0;
   begin
      if Tok'Length = 0 then
         return False;
      end if;
      if Tok (I) = '-' then
         I := I + 1;
         if I > Tok'Last then
            return False;
         end if;
      end if;
      while I <= Tok'Last and then Tok (I) in '0' .. '9' loop
         Int_Digits := Int_Digits + 1;
         I := I + 1;
      end loop;
      if Int_Digits = 0 then
         return False;
      end if;
      if I > Tok'Last then
         return True;
      end if;
      if Tok (I) /= '.' then
         return False;
      end if;
      I := I + 1;
      while I <= Tok'Last and then Tok (I) in '0' .. '9' loop
         Frac_Digits := Frac_Digits + 1;
         I := I + 1;
      end loop;
      return Frac_Digits > 0 and then I > Tok'Last;
   end Is_Number;

   procedure Tokenize (Line : String; Tokens : out String_Vectors.Vector) is
      I     : Integer := Line'First;
      Start : Integer;
   begin
      Tokens.Clear;
      while I <= Line'Last loop
         if Is_Space (Line (I)) then
            I := I + 1;
         elsif Line (I) = '(' or else Line (I) = ')' then
            Tokens.Append (Line (I .. I));
            I := I + 1;
         else
            Start := I;
            while I <= Line'Last
              and then not Is_Space (Line (I))
              and then Line (I) /= '('
              and then Line (I) /= ')'
            loop
               I := I + 1;
            end loop;
            Tokens.Append (Line (Start .. I - 1));
         end if;
      end loop;
   end Tokenize;

   function Parse_Expr
     (Tokens : String_Vectors.Vector;
      Pos    : in out Natural;
      Err    : out Eval_Error) return Expr_Access
   is
      Count : constant Natural := Natural (Tokens.Length);
   begin
      Err := Err_None;
      if Pos >= Count then
         Err := Err_Syntax;
         return null;
      end if;

      declare
         Tok : constant String := Tokens.Element (Pos);
      begin
         Pos := Pos + 1;
         if Tok = ")" then
            Err := Err_Syntax;
            return null;
         end if;
         if Tok /= "(" then
            if Is_Number (Tok) then
               begin
                  return new Expr_Node'(Kind => Expr_Num, Num => Long_Float'Value (Tok), others => <>);
               exception
                  when Constraint_Error =>
                     Err := Err_Syntax;
                     return null;
               end;
            elsif Is_Ident (Tok) then
               return new Expr_Node'(Kind => Expr_Var, Name => To_Unbounded_String (Tok), others => <>);
            else
               Err := Err_Syntax;
               return null;
            end if;
         end if;
      end;

      if Pos >= Count or else Tokens.Element (Pos) = ")" then
         Err := Err_Syntax;
         return null;
      end if;

      declare
         Head : constant String := Tokens.Element (Pos);
      begin
         Pos := Pos + 1;

         if Head = "let" then
            if Pos >= Count then
               Err := Err_Syntax;
               return null;
            end if;
            declare
               Var_Name : constant String := Tokens.Element (Pos);
               Val_Expr : Expr_Access;
               Body_Exp : Expr_Access;
            begin
               Pos := Pos + 1;
               if not Is_Ident (Var_Name) then
                  Err := Err_Syntax;
                  return null;
               end if;
               Val_Expr := Parse_Expr (Tokens, Pos, Err);
               if Val_Expr = null then
                  return null;
               end if;
               Body_Exp := Parse_Expr (Tokens, Pos, Err);
               if Body_Exp = null then
                  Free_Expr (Val_Expr);
                  return null;
               end if;
               if Pos >= Count or else Tokens.Element (Pos) /= ")" then
                  Free_Expr (Val_Expr);
                  Free_Expr (Body_Exp);
                  Err := Err_Syntax;
                  return null;
               end if;
               Pos := Pos + 1;
               return new Expr_Node'
                 (Kind   => Expr_Let,
                  Name   => To_Unbounded_String (Var_Name),
                  Left   => Val_Expr,
                  Right  => Body_Exp,
                  others => <>);
            end;
         end if;

         if Head = "call" then
            if Pos >= Count then
               Err := Err_Syntax;
               return null;
            end if;
            declare
               Fn_Name : constant String := Tokens.Element (Pos);
               Node    : Expr_Access;
               Arg     : Expr_Access;
            begin
               Pos := Pos + 1;
               if not Is_Ident (Fn_Name) then
                  Err := Err_Syntax;
                  return null;
               end if;
               Node := new Expr_Node'
                 (Kind => Expr_Call, Name => To_Unbounded_String (Fn_Name), others => <>);
               while Pos < Count and then Tokens.Element (Pos) /= ")" loop
                  Arg := Parse_Expr (Tokens, Pos, Err);
                  if Arg = null then
                     Free_Expr (Node);
                     return null;
                  end if;
                  Node.Args.Append (Arg);
               end loop;
               if Pos >= Count or else Tokens.Element (Pos) /= ")" then
                  Free_Expr (Node);
                  Err := Err_Syntax;
                  return null;
               end if;
               Pos := Pos + 1;
               return Node;
            end;
         end if;

         if Head = "neg" or else Head = "+" or else Head = "-" or else Head = "*" or else Head = "/" then
            declare
               Args : Expr_Vectors.Vector;
               Arg  : Expr_Access;
               Node : Expr_Access;
            begin
               while Pos < Count and then Tokens.Element (Pos) /= ")" loop
                  Arg := Parse_Expr (Tokens, Pos, Err);
                  if Arg = null then
                     if Natural (Args.Length) > 0 then
                        for I in 0 .. Natural (Args.Length) - 1 loop
                           declare
                              Tmp : Expr_Access := Args.Element (I);
                           begin
                              Free_Expr (Tmp);
                           end;
                        end loop;
                     end if;
                     return null;
                  end if;
                  Args.Append (Arg);
               end loop;
               if Pos >= Count or else Tokens.Element (Pos) /= ")" then
                  if Natural (Args.Length) > 0 then
                     for I in 0 .. Natural (Args.Length) - 1 loop
                        declare
                           Tmp : Expr_Access := Args.Element (I);
                        begin
                           Free_Expr (Tmp);
                        end;
                     end loop;
                  end if;
                  Err := Err_Syntax;
                  return null;
               end if;
               Pos := Pos + 1;

               if Head = "neg" then
                  if Natural (Args.Length) /= 1 then
                     if Natural (Args.Length) > 0 then
                        for I in 0 .. Natural (Args.Length) - 1 loop
                           declare
                              Tmp : Expr_Access := Args.Element (I);
                           begin
                              Free_Expr (Tmp);
                           end;
                        end loop;
                     end if;
                     Err := Err_Arity;
                     return null;
                  end if;
                  Node := new Expr_Node'(Kind => Expr_Neg, Left => Args.Element (0), others => <>);
                  return Node;
               end if;

               if Natural (Args.Length) /= 2 then
                  if Natural (Args.Length) > 0 then
                     for I in 0 .. Natural (Args.Length) - 1 loop
                        declare
                           Tmp : Expr_Access := Args.Element (I);
                        begin
                           Free_Expr (Tmp);
                        end;
                     end loop;
                  end if;
                  Err := Err_Arity;
                  return null;
               end if;

               Node := new Expr_Node'
                 (Kind   => Expr_Bin,
                  Op     => (if Head = "+" then Op_Add
                             elsif Head = "-" then Op_Sub
                             elsif Head = "*" then Op_Mul
                             else Op_Div),
                  Left   => Args.Element (0),
                  Right  => Args.Element (1),
                  others => <>);
               return Node;
            end;
         end if;

         Err := Err_Syntax;
         return null;
      end;
   end Parse_Expr;

   type Binding is record
      Name  : Unbounded_String;
      Value : Long_Float;
   end record;

   package Env_Vectors is new Ada.Containers.Vectors
     (Index_Type   => Natural,
      Element_Type => Binding);

   function Lookup_Env (Env : Env_Vectors.Vector; Name : String; Out_Val : out Long_Float) return Boolean is
      Len : constant Natural := Natural (Env.Length);
   begin
      if Len > 0 then
         for I in reverse 0 .. Len - 1 loop
            if To_String (Env.Element (I).Name) = Name then
               Out_Val := Env.Element (I).Value;
               return True;
            end if;
         end loop;
      end if;
      Out_Val := 0.0;
      return False;
   end Lookup_Env;

   function Safe_Pow (Base, Exponent : Long_Float; Err : out Eval_Error) return Long_Float is
      Res : Long_Float;
   begin
      Err := Err_None;
      if Exponent = 0.0 then
         return 1.0;
      end if;
      if Base = 0.0 then
         if Exponent > 0.0 then
            return 0.0;
         end if;
         Err := Err_Div_Zero;
         return 0.0;
      end if;
      if Base < 0.0 then
         if Long_Float'Floor (Exponent) /= Exponent then
            Err := Err_Div_Zero;
            return 0.0;
         end if;
         Res := LF_Math."**" (-Base, Exponent);
         if Long_Float'Floor (Exponent / 2.0) * 2.0 /= Exponent then
            Res := -Res;
         end if;
      else
         Res := LF_Math."**" (Base, Exponent);
      end if;
      if not Res'Valid then
         Err := Err_Div_Zero;
         return 0.0;
      end if;
      return Res;
   exception
      when Constraint_Error | Ada.Numerics.Argument_Error =>
         Err := Err_Div_Zero;
         return 0.0;
   end Safe_Pow;

   function Eval_Expr
     (E   : Expr_Access;
      Env : in out Env_Vectors.Vector;
      Err : out Eval_Error) return Long_Float
   is
   begin
      Err := Err_None;
      case E.Kind is
         when Expr_Num =>
            return E.Num;
         when Expr_Var =>
            declare
               Found_Val : Long_Float;
            begin
               if not Lookup_Env (Env, To_String (E.Name), Found_Val) then
                  Err := Err_Unbound_Var;
                  return 0.0;
               end if;
               return Found_Val;
            end;
         when Expr_Neg =>
            declare
               V   : constant Long_Float := Eval_Expr (E.Left, Env, Err);
               Out_Val : Long_Float;
            begin
               if Err /= Err_None then
                  return 0.0;
               end if;
               Out_Val := -V;
               if not Out_Val'Valid then
                  Err := Err_Div_Zero;
                  return 0.0;
               end if;
               return Out_Val;
            end;
         when Expr_Bin =>
            declare
               L       : Long_Float;
               R       : Long_Float;
               Out_Val : Long_Float;
            begin
               L := Eval_Expr (E.Left, Env, Err);
               if Err /= Err_None then
                  return 0.0;
               end if;
               R := Eval_Expr (E.Right, Env, Err);
               if Err /= Err_None then
                  return 0.0;
               end if;
               case E.Op is
                  when Op_Add => Out_Val := L + R;
                  when Op_Sub => Out_Val := L - R;
                  when Op_Mul => Out_Val := L * R;
                  when Op_Div =>
                     if R = 0.0 then
                        Err := Err_Div_Zero;
                        return 0.0;
                     end if;
                     Out_Val := L / R;
               end case;
               if not Out_Val'Valid then
                  Err := Err_Div_Zero;
                  return 0.0;
               end if;
               return Out_Val;
            exception
               when Constraint_Error =>
                  Err := Err_Div_Zero;
                  return 0.0;
            end;
         when Expr_Let =>
            declare
               Val : constant Long_Float := Eval_Expr (E.Left, Env, Err);
               Res : Long_Float;
            begin
               if Err /= Err_None then
                  return 0.0;
               end if;
               Env.Append ((Name => E.Name, Value => Val));
               Res := Eval_Expr (E.Right, Env, Err);
               Env.Delete_Last;
               return Res;
            end;
         when Expr_Call =>
            declare
               Fn_Name  : constant String := To_String (E.Name);
               Expected : Natural;
               Fn_Id    : Natural;
               Vals     : array (0 .. 2) of Long_Float := (others => 0.0);
               Out_Val  : Long_Float;
            begin
               if Fn_Name = "abs" then
                  Expected := 1;
                  Fn_Id := 0;
               elsif Fn_Name = "min" then
                  Expected := 2;
                  Fn_Id := 1;
               elsif Fn_Name = "max" then
                  Expected := 2;
                  Fn_Id := 2;
               elsif Fn_Name = "pow" then
                  Expected := 2;
                  Fn_Id := 3;
               elsif Fn_Name = "clamp" then
                  Expected := 3;
                  Fn_Id := 4;
               else
                  Err := Err_Unknown_Fn;
                  return 0.0;
               end if;

               if Natural (E.Args.Length) /= Expected then
                  Err := Err_Arity;
                  return 0.0;
               end if;

               for I in 0 .. Expected - 1 loop
                  Vals (I) := Eval_Expr (E.Args.Element (I), Env, Err);
                  if Err /= Err_None then
                     return 0.0;
                  end if;
               end loop;

               case Fn_Id is
                  when 0 =>
                     Out_Val := abs Vals (0);
                  when 1 =>
                     Out_Val := Long_Float'Min (Vals (0), Vals (1));
                  when 2 =>
                     Out_Val := Long_Float'Max (Vals (0), Vals (1));
                  when 3 =>
                     Out_Val := Safe_Pow (Vals (0), Vals (1), Err);
                     if Err /= Err_None then
                        return 0.0;
                     end if;
                  when others =>
                     Out_Val := Long_Float'Min (Long_Float'Max (Vals (0), Vals (1)), Vals (2));
               end case;

               if not Out_Val'Valid then
                  Err := Err_Div_Zero;
                  return 0.0;
               end if;
               return Out_Val;
            exception
               when Constraint_Error =>
                  Err := Err_Div_Zero;
                  return 0.0;
            end;
      end case;
   end Eval_Expr;

   File   : Ada.Text_IO.File_Type;
   Tokens : String_Vectors.Vector;
   Env    : Env_Vectors.Vector;
begin
   if Ada.Command_Line.Argument_Count < 1 then
      Ada.Text_IO.Put_Line (Ada.Text_IO.Standard_Error, "Usage: program <input_file>");
      Ada.Command_Line.Set_Exit_Status (Ada.Command_Line.Failure);
      return;
   end if;

   Ada.Text_IO.Open (File, Ada.Text_IO.In_File, Ada.Command_Line.Argument (1));
   while not Ada.Text_IO.End_Of_File (File) loop
      declare
         Raw_Line : constant String := Ada.Text_IO.Get_Line (File);
         Line     : constant String := Trim_WS (Raw_Line);
      begin
         if Line'Length > 0 and then Line (Line'First) /= '#' then
            Tokenize (Line, Tokens);
            declare
               Pos  : Natural := 0;
               Err  : Eval_Error := Err_None;
               Tree : Expr_Access := Parse_Expr (Tokens, Pos, Err);
            begin
               if Tree /= null and then Pos /= Natural (Tokens.Length) then
                  Free_Expr (Tree);
                  Err := Err_Syntax;
               end if;

               if Tree /= null and then Err = Err_None then
                  Env.Clear;
                  declare
                     Val        : constant Long_Float := Eval_Expr (Tree, Env, Err);
                     Normalized : Long_Float;
                  begin
                     if Err = Err_None then
                        Normalized := (if abs Val < 1.0e-12 then 0.0 else Val);
                        Ada.Text_IO.Put_Line ("ok " & Format_Fixed (Normalized));
                     else
                        Ada.Text_IO.Put_Line ("error " & Error_Tag (Err));
                     end if;
                  end;
               else
                  Ada.Text_IO.Put_Line ("error " & Error_Tag (Err));
               end if;

               Free_Expr (Tree);
            end;
         end if;
      end;
   end loop;
   Ada.Text_IO.Close (File);
end Main;
