(* Companion interface CLib.i3 declares the external libc symbol:
   INTERFACE CLib;
   IMPORT Ctypes;
   <* EXTERNAL abs *>
   PROCEDURE abs (value: Ctypes.int): Ctypes.int;
   END CLib. *)
MODULE Main;

IMPORT CLib;

VAR
  fromNegative := CLib.abs (-42);
  fromPositive := CLib.abs (17);
BEGIN
  <* ASSERT fromNegative = 42 *>
  <* ASSERT fromPositive = 17 *>
END Main.
