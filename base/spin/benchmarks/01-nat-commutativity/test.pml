#include "code.pml"

ltl safety {
  [] (checked -> (sum_ab == sum_ba && sum_zero == cur_a))
}
