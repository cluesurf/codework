! Step 1: gfortran -O2 -fprofile-generate profile-guided-optimization.f90 -o pgo && ./pgo
! Step 2: gfortran -O2 -fprofile-use profile-guided-optimization.f90 -o pgo
program profile_guided_optimization
  implicit none
  integer :: iteration, fast_hits
  fast_hits = 0
  do iteration = 1, 100
    if (classify(merge(1, 0, iteration <= 99)) == 'fast') fast_hits = fast_hits + 1
  end do
  print '(A,1X,I0)', classify(1), fast_hits
contains
  character(len=4) function classify(x)
    integer, intent(in) :: x
    if (x > 0) then
      classify = 'fast'
    else
      classify = 'slow'
    end if
  end function classify
end program profile_guided_optimization
