! Compile with coarrays: gfortran -fcoarray=single distributed-domains.f90 (or caf for multi-image)
program distributed_domains
  implicit none
  integer, parameter :: domain_size = 16
  integer :: images, me, block_size, first_index, local_index
  integer, allocatable :: distributed_array(:)[:]

  images = num_images()
  me = this_image()
  block_size = domain_size / images
  first_index = (me - 1) * block_size + 1

  allocate(distributed_array(block_size)[*])
  do concurrent (local_index = 1:block_size)
    distributed_array(local_index) = (first_index + local_index - 1) * 2
  end do
  sync all

  if (me == 1) print '(4(I0,1X))', distributed_array(1:min(4, block_size))
end program distributed_domains
