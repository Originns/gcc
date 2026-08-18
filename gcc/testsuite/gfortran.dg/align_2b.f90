! { dg-do compile }
!
! ALIGN(n) below the natural alignment of the type.  This is only caught
! during translation, which gfortran skips once any earlier error was
! seen, so it needs a file of its own.  The error is reported on the
! declaration, not on the ATTRIBUTES statement.

subroutine sub_d
  real(kind=8) :: d ! { dg-error "smaller than the natural alignment" }
  !GCC$ ATTRIBUTES ALIGN(2) :: d
  d = 1.0d0
end subroutine sub_d
