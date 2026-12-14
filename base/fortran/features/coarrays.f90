! Compile with coarrays enabled: gfortran -fcoarray=single coarrays.f90 (or caf for multi-image)
program coarrays
  implicit none
  integer :: shared_value[*]
  integer :: peer_value

  shared_value = this_image() * 10
  sync all

  if (this_image() == 1) then
    if (num_images() >= 2) then
      peer_value = shared_value[2]
    else
      peer_value = shared_value[1]
    end if
    print '(I0)', peer_value
  end if
end program coarrays
