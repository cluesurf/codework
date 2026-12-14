#include "code.pml"

init {
  byte a = 0;
  byte b = 0;
  byte sum_ab = 0;
  byte sum_ba = 0;
  byte sum_zero = 0;

  do
  :: a <= 8 ->
       add_nat(a, 0, sum_zero);
       assert(sum_zero == a);
       b = 0;
       do
       :: b <= 8 ->
            add_nat(a, b, sum_ab);
            add_nat(b, a, sum_ba);
            assert(sum_ab == sum_ba);
            b = b + 1
       :: b > 8 -> break
       od;
       a = a + 1
  :: a > 8 -> break
  od
}
