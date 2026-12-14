module token_issuer_module
  implicit none
  type :: token_issuer
  contains
    procedure, non_overridable :: algorithm
    procedure :: label => base_label
  end type token_issuer

  type, extends(token_issuer) :: custom_issuer
  contains
    procedure :: label => custom_label
    ! procedure :: algorithm => custom_algorithm  ! compile error: NON_OVERRIDABLE
  end type custom_issuer
contains
  function algorithm(self) result(name)
    class(token_issuer), intent(in) :: self
    character(len=:), allocatable :: name
    name = 'SHA-256'
  end function algorithm

  function base_label(self) result(name)
    class(token_issuer), intent(in) :: self
    character(len=:), allocatable :: name
    name = 'default'
  end function base_label

  function custom_label(self) result(name)
    class(custom_issuer), intent(in) :: self
    character(len=:), allocatable :: name
    name = 'custom'
  end function custom_label
end module token_issuer_module

program final_methods
  use token_issuer_module
  implicit none
  type(custom_issuer) :: issuer
  print '(A,1X,A)', issuer%algorithm(), issuer%label()
end program final_methods
