! Build: gfortran --coverage coverage-instrumentation.f90 -o test_coverage
! Run:   ./test_coverage && gcov coverage-instrumentation.f90
program coverage_instrumentation
  implicit none
  if (classify(5) /= 'positive') error stop 'expected positive'
  print '(A)', classify(5)
contains
  function classify(n) result(label)
    integer, intent(in) :: n
    character(len=:), allocatable :: label
    if (n > 0) then
      label = 'positive'      ! Covered: 1 hit
    else
      label = 'non-positive'  ! Uncovered: 0 hits
    end if
  end function classify
end program coverage_instrumentation
