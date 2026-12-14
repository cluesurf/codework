program nominal_compatibility
  implicit none
  type :: account
    integer :: id
  end type account
  type :: customer
    integer :: id
  end type customer

  print '(A)', close_account(account(1))
  ! print '(A)', close_account(customer(1))  ! compile-time nominal type error
contains
  function close_account(entry) result(message)
    type(account), intent(in) :: entry
    character(len=:), allocatable :: message
    character(len=16) :: id_text
    write(id_text, '(I0)') entry%id
    message = 'closed-' // trim(id_text)
  end function close_account
end program nominal_compatibility
