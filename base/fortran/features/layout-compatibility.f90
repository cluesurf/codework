program layout_compatibility
  use, intrinsic :: iso_c_binding, only: c_int8_t, c_int16_t, c_intptr_t, c_sizeof, c_loc
  implicit none
  type, bind(c) :: packet_header
    integer(c_int8_t) :: tag
    integer(c_int8_t) :: flags
    integer(c_int16_t) :: length
  end type packet_header

  type(packet_header), target :: header
  integer(c_intptr_t) :: base_address, offset_tag, offset_flags, offset_length

  base_address  = transfer(c_loc(header), 0_c_intptr_t)
  offset_tag    = transfer(c_loc(header%tag), 0_c_intptr_t) - base_address
  offset_flags  = transfer(c_loc(header%flags), 0_c_intptr_t) - base_address
  offset_length = transfer(c_loc(header%length), 0_c_intptr_t) - base_address

  print '(I0,1X,I0,1X,I0,1X,I0)', c_sizeof(header), offset_tag, offset_flags, offset_length
end program layout_compatibility
