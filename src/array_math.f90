module array_math
   implicit none(type, external)
   private
   public :: sum_squares
contains
   pure function sum_squares(x) result(total)
      integer, intent(in) :: x(:)
      integer :: total

      total = sum(x**2)
   end function sum_squares
end module array_math
