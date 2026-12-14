program computed_goto
  implicit none
  print '(A)', evaluate_operation(1)
  print '(A)', evaluate_operation(2)
  print '(A)', evaluate_operation(3)
contains
  character(len=3) function evaluate_operation(opcode)
    integer, intent(in) :: opcode
    goto (10, 20, 30), opcode
    evaluate_operation = 'err'
    return
10  evaluate_operation = 'add'
    return
20  evaluate_operation = 'sub'
    return
30  evaluate_operation = 'mul'
  end function evaluate_operation
end program computed_goto
