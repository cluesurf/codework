module function_table_module
  implicit none
  abstract interface
    integer function integer_operation(x)
      integer, intent(in) :: x
    end function integer_operation
  end interface

  type :: operation_slot
    procedure(integer_operation), pointer, nopass :: apply => null()
  end type operation_slot
contains
  integer function add_one(x)
    integer, intent(in) :: x
    add_one = x + 1
  end function add_one

  integer function square(x)
    integer, intent(in) :: x
    square = x * x
  end function square

  integer function apply_all(operations, initial)
    type(operation_slot), intent(in) :: operations(:)
    integer, intent(in) :: initial
    integer :: index
    apply_all = initial
    do index = 1, size(operations)
      apply_all = operations(index)%apply(apply_all)
    end do
  end function apply_all
end module function_table_module

program first_class_functions
  use function_table_module
  implicit none
  type(operation_slot) :: operations(2)
  operations(1)%apply => add_one
  operations(2)%apply => square
  print '(I0)', apply_all(operations, 3)
end program first_class_functions
