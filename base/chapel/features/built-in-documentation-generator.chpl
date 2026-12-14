// Generate browsable HTML API docs with exit code 0:
//   chpldoc built-in-documentation-generator.chpl
// Or inside a Mason package:
//   mason doc

/* Computes the total price after applying a fractional tax rate.

   :arg price: Base price before tax.
   :type price: real
   :arg rate: Fractional tax rate (for example, 0.08 for 8%).
   :type rate: real

   :returns: Total price including tax.
   :rtype: real
*/
public proc addTax(price: real, rate: real): real {
  return price * (1.0 + rate);
}

writeln(addTax(100.0, 0.08));
