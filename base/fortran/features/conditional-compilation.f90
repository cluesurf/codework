! Preprocess target guards: gfortran -cpp conditional-compilation.f90
program conditional_compilation
  implicit none
  print '(A)', platform_separator()
contains
  character(len=1) function platform_separator()
#ifdef _WIN32
    platform_separator = '\'
#else
    platform_separator = '/'
#endif
  end function platform_separator
end program conditional_compilation
