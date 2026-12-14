program labeled_exits
  implicit none
  integer :: grid(2, 3), found_row, found_column
  grid = reshape([1, 2, 3, 4, 5, 6], [2, 3], order=[2, 1])
  call find_target(grid, 5, found_row, found_column)
  print '(I0,1X,I0)', found_row, found_column
  call find_target(grid, 9, found_row, found_column)
  print '(I0,1X,I0)', found_row, found_column
contains
  subroutine find_target(matrix, target, out_row, out_column)
    integer, intent(in) :: matrix(:, :), target
    integer, intent(out) :: out_row, out_column
    integer :: row, column
    out_row = -1
    out_column = -1
    outer: do row = 1, size(matrix, 1)
      do column = 1, size(matrix, 2)
        if (matrix(row, column) == target) then
          out_row = row - 1
          out_column = column - 1
          exit outer
        end if
      end do
    end do outer
  end subroutine find_target
end program labeled_exits
