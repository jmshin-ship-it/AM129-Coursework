module leapfrog_mod
  use utility
  implicit none
contains

  subroutine compute_force(x, f, N, K, alpha)
    ! Computes f_i with fixed boundary conditions x_0 = x_{N+1} = 0
    integer, intent(in) :: N
    real(fp), intent(in) :: K, alpha
    real(fp), intent(in)  :: x(:)
    real(fp), intent(out) :: f(:)
    integer :: i
    real(fp) :: xp, xm, lap, nonlin

    do i = 1, N
       if (i == 1) then
          xm = 0.0_fp
       else
          xm = x(i-1)
       end if

       if (i == N) then
          xp = 0.0_fp
       else
          xp = x(i+1)
       end if

       lap    = xp - 2.0_fp*x(i) + xm
       nonlin = 1.0_fp + alpha*(xp - xm)
       f(i)   = K*lap*nonlin
    end do
  end subroutine compute_force


  subroutine leapfrog_step(x_prev, x_curr, x_next, N, dt, K, alpha)
    ! Given x^{n-1} and x^n, compute x^{n+1}
    integer, intent(in) :: N
    real(fp), intent(in) :: dt, K, alpha
    real(fp), intent(in)  :: x_prev(:), x_curr(:)
    real(fp), intent(out) :: x_next(:)
    real(fp), allocatable :: f(:)
    integer :: i

    allocate(f(N))
    call compute_force(x_curr, f, N, K, alpha)

    do i = 1, N
       x_next(i) = 2.0_fp*x_curr(i) - x_prev(i) + dt*dt*f(i)
    end do

    deallocate(f)
  end subroutine leapfrog_step

end module leapfrog_mod

