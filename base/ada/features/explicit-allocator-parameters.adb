with System;
with System.Storage_Elements;
with System.Storage_Pools;

package Fixed_Pools is
   use System.Storage_Elements;

   type Fixed_Buffer_Pool (Capacity : Storage_Count) is
     new System.Storage_Pools.Root_Storage_Pool with
   record
      Buffer : Storage_Array (1 .. Capacity);
      Offset : Storage_Count := 0;
   end record;

   overriding procedure Allocate
     (Pool                     : in out Fixed_Buffer_Pool;
      Storage_Address          : out System.Address;
      Size_In_Storage_Elements : Storage_Count;
      Alignment                : Storage_Count);

   overriding procedure Deallocate
     (Pool                     : in out Fixed_Buffer_Pool;
      Storage_Address          : System.Address;
      Size_In_Storage_Elements : Storage_Count;
      Alignment                : Storage_Count);

   overriding function Storage_Size (Pool : Fixed_Buffer_Pool) return Storage_Count;
end Fixed_Pools;

package body Fixed_Pools is
   overriding procedure Allocate
     (Pool                     : in out Fixed_Buffer_Pool;
      Storage_Address          : out System.Address;
      Size_In_Storage_Elements : Storage_Count;
      Alignment                : Storage_Count)
   is
      Step    : constant Storage_Count := (if Alignment = 0 then 1 else Alignment);
      Aligned : constant Storage_Count := ((Pool.Offset + Step - 1) / Step) * Step;
   begin
      if Size_In_Storage_Elements = 0 then
         Storage_Address := System.Null_Address;
         return;
      end if;
      if Aligned + Size_In_Storage_Elements > Pool.Capacity then
         raise Storage_Error;
      end if;
      Storage_Address := Pool.Buffer (Aligned + 1)'Address;
      Pool.Offset := Aligned + Size_In_Storage_Elements;
   end Allocate;

   overriding procedure Deallocate
     (Pool                     : in out Fixed_Buffer_Pool;
      Storage_Address          : System.Address;
      Size_In_Storage_Elements : Storage_Count;
      Alignment                : Storage_Count)
   is
      pragma Unreferenced (Pool, Storage_Address, Size_In_Storage_Elements, Alignment);
   begin
      null;
   end Deallocate;

   overriding function Storage_Size (Pool : Fixed_Buffer_Pool) return Storage_Count is
   begin
      return Pool.Capacity;
   end Storage_Size;
end Fixed_Pools;

with Ada.Text_IO;
with Ada.Unchecked_Deallocation;
with Fixed_Pools;

procedure Explicit_Allocator_Parameters is
   generic
      Pool : in out Fixed_Pools.Fixed_Buffer_Pool;
   function Join_With_Dash (Left, Right : String) return String;

   function Join_With_Dash (Left, Right : String) return String is
      type String_Access is access String;
      for String_Access'Storage_Pool use Pool;
      procedure Free is new Ada.Unchecked_Deallocation (String, String_Access);
      Ptr    : String_Access := new String'(Left & "-" & Right);
      Result : constant String := Ptr.all;
   begin
      Free (Ptr);
      return Result;
   end Join_With_Dash;

   Ok_Pool   : Fixed_Pools.Fixed_Buffer_Pool (Capacity => 64);
   Tiny_Pool : Fixed_Pools.Fixed_Buffer_Pool (Capacity => 2);
   function Join_Ok is new Join_With_Dash (Ok_Pool);
   function Join_Tiny is new Join_With_Dash (Tiny_Pool);
begin
   Ada.Text_IO.Put_Line (Join_Ok ("foo", "bar"));
   begin
      Ada.Text_IO.Put_Line (Join_Tiny ("foo", "bar"));
   exception
      when Storage_Error =>
         Ada.Text_IO.Put_Line ("OutOfMemory");
   end;
end Explicit_Allocator_Parameters;
