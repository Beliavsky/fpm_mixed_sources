pure subroutine increment(x)
   implicit none(type, external)
   integer, intent(inout) :: x

   x = x + 1
end subroutine increment

pure function twice(x) result(y)
   implicit none(type, external)
   integer, intent(in) :: x
   integer :: y

   y = 2*x
end function twice
