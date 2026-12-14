program inout_exclusive_parameters
  implicit none
  integer :: balance, other
  balance = 100
  other = 25
  call deposit(balance, 40)
  print '(I0)', balance
  call transfer_amount(balance, other, 20)
  print '(I0,1X,I0)', balance, other
  ! call transfer_amount(balance, balance, 20)  ! illegal aliasing of intent(inout) arguments
contains
  subroutine deposit(account_balance, amount)
    integer, intent(inout) :: account_balance
    integer, intent(in) :: amount
    account_balance = account_balance + amount
  end subroutine deposit

  subroutine transfer_amount(source, target, amount)
    integer, intent(inout) :: source, target
    integer, intent(in) :: amount
    source = source - amount
    target = target + amount
  end subroutine transfer_amount
end program inout_exclusive_parameters
