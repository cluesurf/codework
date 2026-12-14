module json_parser
  implicit none
contains
  function parse(source) result(status)
    character(len=*), intent(in) :: source
    character(len=:), allocatable :: status
    status = merge('json_ok ', 'json_err', len(source) >= 2)
    status = trim(status)
  end function parse
end module json_parser

module toml_parser
  implicit none
contains
  function parse(source) result(status)
    character(len=*), intent(in) :: source
    character(len=:), allocatable :: status
    status = merge('toml_ok ', 'toml_err', index(source, '=') > 0)
    status = trim(status)
  end function parse
end module toml_parser

program import_aliases
  use json_parser, only: parse_json => parse
  use toml_parser, only: parse_toml => parse
  implicit none
  print '(A)', parse_json('{}')
  print '(A)', parse_toml('a = 1')
end program import_aliases
