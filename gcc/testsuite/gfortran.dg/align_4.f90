! { dg-do compile }
!
! Invalid uses of the !GCC$ ALLOCATE (...) ALIGN(n) directive.

subroutine bad_value
  real, allocatable :: a(:)
  !GCC$ ALLOCATE (a) ALIGN(24) ! { dg-error "must be a positive power of two" }
  allocate (a(4))
end subroutine bad_value

subroutine bad_syntax
  real, allocatable :: b(:)
  !GCC$ ALLOCATE (b) ! { dg-error "Syntax error in !GCC\\\$ ALLOCATE directive" }
  allocate (b(4))
end subroutine bad_syntax

subroutine not_before_allocate
  real, allocatable :: c(:)
  integer :: i
  !GCC$ ALLOCATE (c) ALIGN(64)
  i = 1 ! { dg-error "not immediately before an ALLOCATE statement" }
  allocate (c(4))
end subroutine not_before_allocate
