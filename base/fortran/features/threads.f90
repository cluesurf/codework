! Compile with OpenMP threads: gfortran -fopenmp threads.f90 -o threads
program threads
  use omp_lib
  implicit none
  integer, parameter :: left_chunk(3) = [1, 2, 3]
  integer, parameter :: right_chunk(3) = [4, 5, 6]
  integer :: partial_sums(2)

  !$omp parallel sections num_threads(2)
  !$omp section
    partial_sums(1) = sum(left_chunk)
  !$omp section
    partial_sums(2) = sum(right_chunk)
  !$omp end parallel sections

  print '(I0)', sum(partial_sums)
end program threads
