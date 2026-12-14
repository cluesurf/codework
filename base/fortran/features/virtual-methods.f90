module animal_module
  implicit none
  type :: animal
  contains
    procedure :: sound => animal_sound
  end type animal

  type, extends(animal) :: dog
  contains
    procedure :: sound => dog_sound
  end type dog

  type, extends(animal) :: cat
  contains
    procedure :: sound => cat_sound
  end type cat

  type :: animal_slot
    class(animal), allocatable :: entry
  end type animal_slot
contains
  function animal_sound(self) result(text)
    class(animal), intent(in) :: self
    character(len=:), allocatable :: text
    text = 'silent'
  end function animal_sound

  function dog_sound(self) result(text)
    class(dog), intent(in) :: self
    character(len=:), allocatable :: text
    text = 'woof'
  end function dog_sound

  function cat_sound(self) result(text)
    class(cat), intent(in) :: self
    character(len=:), allocatable :: text
    text = 'meow'
  end function cat_sound
end module animal_module

program virtual_methods
  use animal_module
  implicit none
  type(animal_slot) :: animals(2)
  integer :: index
  animals(1)%entry = dog()
  animals(2)%entry = cat()
  do index = 1, 2
    print '(A)', animals(index)%entry%sound()
  end do
end program virtual_methods
