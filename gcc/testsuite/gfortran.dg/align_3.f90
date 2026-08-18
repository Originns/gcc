! { dg-do run }
!
! ALLOCATE honours ALIGN from both the attribute and the directive.
! Repeated because plain malloc may return an aligned block by chance.

program align_3
  implicit none

  real(kind=4), allocatable :: attr_arr(:)
  !GCC$ ATTRIBUTES ALIGN(64) :: attr_arr

  real(kind=4), allocatable :: attr_scalar
  !GCC$ ATTRIBUTES ALIGN(64) :: attr_scalar

  ! Aligned by the directive only.
  real(kind=4), allocatable :: dir_arr(:)

  ! Attribute says 32, directive below says 128; 128 must win.
  real(kind=4), allocatable :: both(:)
  !GCC$ ATTRIBUTES ALIGN(32) :: both

  integer :: i

  do i = 1, 8
     allocate (attr_arr(13))
     if (iand (loc (attr_arr), 63_8) /= 0) stop 1

     allocate (attr_scalar)
     if (iand (loc (attr_scalar), 63_8) /= 0) stop 2

     !GCC$ ALLOCATE (dir_arr) ALIGN(128)
     allocate (dir_arr(7))
     if (iand (loc (dir_arr), 127_8) /= 0) stop 3

     !GCC$ ALLOCATE (both) ALIGN(128)
     allocate (both(9))
     if (iand (loc (both), 127_8) /= 0) stop 4

     deallocate (attr_arr, attr_scalar, dir_arr, both)
  end do
end program align_3
