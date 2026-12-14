program records
  implicit none
  type :: book
    character(len=32) :: title
    integer :: pages
  end type book

  type(book), parameter :: classic = book(title='SICP', pages=657)
  character(len=16) :: page_text

  write(page_text, '(I0)') classic%pages
  print '(A)', trim(classic%title) // ' (' // trim(page_text) // ' pages)'
end program records
