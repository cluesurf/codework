procedure Module_Signatures with SPARK_Mode => On is
   -- Package specification defines the public signature; private helpers stay hidden.
   package Counter is
      type T is private;
      function Zero return T;
      function Inc (C : T) return T;
      function Value (C : T) return Natural;
   private
      type T is new Natural;
   end Counter;

   package body Counter is
      function Reset return T is (0);
      pragma Unreferenced (Reset);

      function Zero return T is (0);
      function Inc (C : T) return T is (C + 1);
      function Value (C : T) return Natural is (Natural (C));
   end Counter;
begin
   pragma Assert (Counter.Value (Counter.Inc (Counter.Zero)) = 1);
   -- Counter.Reset is hidden from the specification and fails at compile time.
end Module_Signatures;
