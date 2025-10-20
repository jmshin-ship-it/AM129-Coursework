! File: timestep.f90
! Author: Ian May
! Purpose: Provide subroutines to march particle state forward in time

module timestep
  use utility, only: fp
  implicit none
  private
  public :: take_step
contains

  ! ===========================================
  ! Subroutine: take_step
  ! Advances the system by one time step using
  ! Velocity Verlet integration
  ! ===========================================
  subroutine take_step(dt, mass, pos_old, mom_old, pos_new, mom_new)
    implicit none
    real(fp), intent(in) :: dt
    real(fp), intent(in) :: mass(2)
    real(fp), intent(in) :: pos_old(2,2), mom_old(2,2)
    real(fp), intent(out) :: pos_new(2,2), mom_new(2,2)

    real(fp) :: vel(2,2)
    real(fp) :: acc_old(2,2), acc_new(2,2)

    ! ---- Step 2a: Compute velocity from momentum
    vel(:,1) = mom_old(:,1) / mass(1)
    vel(:,2) = mom_old(:,2) / mass(2)

    ! ---- Step 2b: Compute acceleration at current position
    acc_old = compute_acceleration(mass, pos_old)

    ! ---- Step 2c: Update position
    pos_new = pos_old + vel*dt + 0.5_fp*acc_old*dt*dt

    ! ---- Step 2d: Recompute acceleration at new position
    acc_new = compute_acceleration(mass, pos_new)

    ! ---- Step 2e: Update velocity using average acceleration
    vel = vel + 0.5_fp*(acc_old + acc_new)*dt

    ! ---- Step 2f: Update momentum
    mom_new(:,1) = mass(1) * vel(:,1)
    mom_new(:,2) = mass(2) * vel(:,2)

  end subroutine take_step

  ! ===========================================
  ! Function: compute_acceleration
  ! Computes acceleration of each particle
  ! due to Newtonian gravity
  ! ===========================================
  function compute_acceleration(mass, pos) result(acc)
    implicit none
    real(fp), intent(in) :: mass(2)
    real(fp), intent(in) :: pos(2,2)
    real(fp) :: acc(2,2)

    real(fp) :: r_vec(2)
    real(fp) :: dist

    ! Vector from particle 1 to particle 2
    r_vec = pos(:,2) - pos(:,1)
    dist = sqrt(sum(r_vec**2))

    ! Acceleration: F = G*m1*m2/r^2, but G=1
    acc(:,1) = mass(2) * r_vec / dist**3
    acc(:,2) = -mass(1) * r_vec / dist**3

  end function compute_acceleration

end module timestep

