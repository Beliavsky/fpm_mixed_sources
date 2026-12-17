program main
   use array_math, only: sum_squares
   ! Alternative with [fortran] implicit-external = true in fpm.toml:
   ! replace the active IMPLICIT NONE and entire INTERFACE block below with:
   !
   ! implicit none
   ! integer :: twice
   !
   ! INCREMENT then has an implicit interface; TWICE also needs its return
   ! type declared. Keep USE ARRAY_MATH for SUM_SQUARES's assumed-shape array.
   implicit none(type, external)
   interface
      pure subroutine increment(x)
         implicit none(type, external)
         integer, intent(inout) :: x
      end subroutine increment

      pure function twice(x) result(y)
         implicit none(type, external)
         integer, intent(in) :: x
         integer :: y
      end function twice
   end interface
   integer :: n

   n = sum_squares([1, 2, 3])
   call increment(n)
   n = twice(n)
   if (n /= 30) error stop "Expected 30"
   print '(a,i0)', 'Result: ', n
end program main
