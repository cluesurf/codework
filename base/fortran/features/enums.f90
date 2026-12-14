program enums
  implicit none
  enum, bind(c)
    enumerator :: RED, YELLOW, GREEN
  end enum
  character(len=6), parameter :: names(0:2) = ['Red   ', 'Yellow', 'Green ']

  print '(A)', trim(names(next_light(RED)))
  print '(A)', trim(names(next_light(GREEN)))
  print '(A)', trim(names(next_light(YELLOW)))
contains
  integer(kind(RED)) function next_light(light)
    integer(kind(RED)), intent(in) :: light
    select case (light)
    case (RED)
      next_light = GREEN
    case (GREEN)
      next_light = YELLOW
    case default
      next_light = RED
    end select
  end function next_light
end program enums
