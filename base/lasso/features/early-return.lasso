<?lasso
define first_even(nums::array)::integer => {
  with n in #nums do => {
    if(#n % 2 == 0) => {
      return #n
    }
  }
  return -1
}

stdoutnl(first_even(array(1, 3, 8, 10)))
?>
