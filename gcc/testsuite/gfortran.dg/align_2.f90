! { dg-do compile }
!
! Invalid arguments to !GCC$ ATTRIBUTES ALIGN(n), all rejected while
! parsing.  See align_2b.f90 for the translation-time case.

subroutine sub_a
  real :: a(4)
  !GCC$ ATTRIBUTES ALIGN(24) :: a ! { dg-error "must be a positive power of two" }
end subroutine sub_a

subroutine sub_b
  real :: b(4)
  !GCC$ ATTRIBUTES ALIGN :: b ! { dg-error "requires a value" }
end subroutine sub_b

subroutine sub_c
  real :: c(4)
  !GCC$ ATTRIBUTES ALIGN(0) :: c ! { dg-error "must be a positive power of two" }
end subroutine sub_c
