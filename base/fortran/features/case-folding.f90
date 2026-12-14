program case_folding
  implicit none
  print '(I0)', run_counter()
contains
  integer function run_counter()
    integer :: TotalCount
    TotalCount = 0
    totalcount = totalcount + 1
    totalcount = totalcount + 1
    run_counter = TOTALCOUNT
  end function run_counter
end program case_folding
