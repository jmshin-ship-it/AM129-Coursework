module output_mod
  use utility
  implicit none
contains

  subroutine write_snapshot(filename, t, x, N)
    ! Write a snapshot of all masses at time t
    character(len=*), intent(in) :: filename
    real(fp), intent(in) :: t
    real(fp), intent(in) :: x(:)
    integer, intent(in)  :: N
    integer :: i, unit

    open(newunit=unit, file=filename, status='replace', action='write')
    write(unit,*) '# t = ', t
    do i = 1, N
       write(unit,'(I6,1X,ES18.10)') i, x(i)
    end do
    close(unit)
  end subroutine write_snapshot


  subroutine append_time_history(filename, t, x_mid)
    ! Append one line: time and value of middle mass
    character(len=*), intent(in) :: filename
    real(fp), intent(in) :: t, x_mid
    integer :: unit

    open(newunit=unit, file=filename, status='unknown', position='append', action='write')
    write(unit,'(ES18.10,1X,ES18.10)') t, x_mid
    close(unit)
  end subroutine append_time_history

end module output_mod
