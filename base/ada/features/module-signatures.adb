with Ada.Text_IO;

procedure Module_Signatures is
   generic
      type T is private;
      with function Zero return T;
      with function Inc (Item : T) return T;
      with function Value (Item : T) return Integer;
   package Counter_Sig is
   end Counter_Sig;

   package Counter is
      type T is private;
      function Zero return T;
      function Inc (Item : T) return T;
      function Value (Item : T) return Integer;
   private
      type T is new Integer;
   end Counter;

   package body Counter is
      -- Hidden body helper; unreachable as Counter.Reset from callers.
      function Reset (Item : T) return T is (0);
      pragma Unreferenced (Reset);

      function Zero return T is (0);
      function Inc (Item : T) return T is (Item + 1);
      function Value (Item : T) return Integer is (Integer (Item));
   end Counter;

   package Checked_Counter is new Counter_Sig
     (T => Counter.T, Zero => Counter.Zero, Inc => Counter.Inc, Value => Counter.Value);
   pragma Unreferenced (Checked_Counter);
begin
   Ada.Text_IO.Put_Line (Integer'Image (Counter.Value (Counter.Inc (Counter.Zero))));
end Module_Signatures;
