module csv_namespace
  implicit none
contains
  function format(items) result(joined)
    character(len=*), intent(in) :: items(:)
    character(len=:), allocatable :: joined
    joined = trim(items(1)) // ',' // trim(items(2))
  end function format
end module csv_namespace

module tsv_namespace
  implicit none
contains
  function format(items) result(joined)
    character(len=*), intent(in) :: items(:)
    character(len=:), allocatable :: joined
    joined = trim(items(1)) // achar(9) // trim(items(2))
  end function format
end module tsv_namespace

program namespaces
  use csv_namespace, only: csv_format => format
  use tsv_namespace, only: tsv_format => format
  implicit none
  character(len=1) :: fields(2) = ['a', 'b']
  print '(A)', csv_format(fields)
  print '(A)', tsv_format(fields)
end program namespaces
