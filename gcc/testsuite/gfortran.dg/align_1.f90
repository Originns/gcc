! { dg-do run }
!
! !GCC$ ATTRIBUTES ALIGN(n) on automatic, static and module variables.

module align_1_mod
  implicit none
  real(kind=4) :: mod_arr(8)
  !GCC$ ATTRIBUTES ALIGN(64) :: mod_arr
end module align_1_mod

program align_1
  use align_1_mod
  implicit none

  real(kind=4) :: stack_arr(9)
  !GCC$ ATTRIBUTES ALIGN(64) :: stack_arr

  real(kind=8) :: stack_scalar
  !GCC$ ATTRIBUTES ALIGN(32) :: stack_scalar

  integer(kind=4) :: stack_int(5)
  !GCC$ ATTRIBUTES ALIGN(16) :: stack_int

  ! Several symbols in one ATTRIBUTES statement.
  real(kind=4) :: pair_a(4), pair_b(4)
  !GCC$ ATTRIBUTES ALIGN(32) :: pair_a, pair_b

  real(kind=4), save :: static_arr(7)
  !GCC$ ATTRIBUTES ALIGN(64) :: static_arr

  if (iand (loc (stack_arr),    63_8) /= 0) stop 1
  if (iand (loc (stack_scalar), 31_8) /= 0) stop 2
  if (iand (loc (stack_int),    15_8) /= 0) stop 3
  if (iand (loc (pair_a),       31_8) /= 0) stop 4
  if (iand (loc (pair_b),       31_8) /= 0) stop 5
  if (iand (loc (static_arr),   63_8) /= 0) stop 6
  if (iand (loc (mod_arr),      63_8) /= 0) stop 7
end program align_1
