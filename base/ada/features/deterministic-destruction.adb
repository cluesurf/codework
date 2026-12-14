with Ada.Containers.Indefinite_Vectors;
with Ada.Finalization;
with Ada.Strings.Unbounded;

package Guards is
   package String_Vectors is new Ada.Containers.Indefinite_Vectors
     (Index_Type   => Natural,
      Element_Type => String);

   type Scope_Guard (Log : access String_Vectors.Vector) is
     new Ada.Finalization.Limited_Controlled with
   record
      Name : Ada.Strings.Unbounded.Unbounded_String;
   end record;

   function Make_Guard
     (Name : String;
      Log  : access String_Vectors.Vector) return Scope_Guard;

   overriding procedure Finalize (Self : in out Scope_Guard);
end Guards;

package body Guards is
   function Make_Guard
     (Name : String;
      Log  : access String_Vectors.Vector) return Scope_Guard
   is
   begin
      return Result : Scope_Guard (Log) do
         Result.Name := Ada.Strings.Unbounded.To_Unbounded_String (Name);
      end return;
   end Make_Guard;

   overriding procedure Finalize (Self : in out Scope_Guard) is
   begin
      Self.Log.Append ("drop:" & Ada.Strings.Unbounded.To_String (Self.Name));
   end Finalize;
end Guards;

with Ada.Text_IO;
with Guards;

procedure Deterministic_Destruction is
   Log : aliased Guards.String_Vectors.Vector;
begin
   declare
      Outer : constant Guards.Scope_Guard := Guards.Make_Guard ("outer", Log'Access);
      pragma Unreferenced (Outer);
   begin
      declare
         Inner : constant Guards.Scope_Guard := Guards.Make_Guard ("inner", Log'Access);
         pragma Unreferenced (Inner);
      begin
         null;
      end;
   end;
   for Entry_Text of Log loop
      Ada.Text_IO.Put_Line (Entry_Text);
   end loop;
end Deterministic_Destruction;
