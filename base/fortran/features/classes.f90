module bank_account_module
  implicit none
  type :: bank_account
    character(len=32) :: owner = ''
    integer :: balance = 0
  contains
    procedure :: deposit
  end type bank_account
contains
  integer function deposit(self, amount)
    class(bank_account), intent(inout) :: self
    integer, intent(in) :: amount
    self%balance = self%balance + amount
    deposit = self%balance
  end function deposit
end module bank_account_module

program classes
  use bank_account_module
  implicit none
  type(bank_account) :: alice, bob
  alice = bank_account('Alice', 100)
  bob = bank_account('Bob', 20)
  print '(I0,1X,I0)', alice%deposit(50), bob%balance
end program classes
