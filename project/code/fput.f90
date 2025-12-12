program fput
  use utility
  use problemSetup        ! nMasses, nSteps, K, alpha, dt, tFinal, C, runName, outFile
  use leapfrog_mod        ! compute_force, leapfrog_step
  use output_mod          ! write_snapshot, append_time_history
  implicit none

  real(fp), allocatable :: x_prev(:), x_curr(:), x_next(:), v0(:), f(:)
  real(fp) :: t
  integer  :: n, mid
  integer  :: n1, n2, n3, n4
  character(len=maxStrLen) :: snapFile

  ! 1. Read simulation parameters from the input file (simulation.init)
  call setup_init()

  ! 2. Allocate arrays based on nMasses from problemSetup
  allocate(x_prev(nMasses), x_curr(nMasses), x_next(nMasses), v0(nMasses), f(nMasses))

  ! 3. Set initial conditions x^0 and v^0
  call set_ics(x_curr, v0)

  ! 4. Compute f^0 and build x^{-1} for leapfrog
  call compute_force(x_curr, f, nMasses, K, alpha)
  x_prev = x_curr - dt*v0 + 0.5_fp*dt*dt*f

  ! 5. Index of middle mass
    mid = (nMasses + 1) / 2

  ! 6. Choose step indices for snapshots (approximately Tf/4, Tf/2, 3Tf/4, Tf)
  n1 = nSteps / 4
  n2 = nSteps / 2
  n3 = (3 * nSteps) / 4
  n4 = nSteps

  ! 7. Time-stepping loop
  t = 0.0_fp

  do n = 1, nSteps
     t = t + dt

     call leapfrog_step(x_prev, x_curr, x_next, nMasses, dt, K, alpha)

     ! Record time history of the middle mass into outFile
     call append_time_history(trim(outFile), t, x_curr(mid))

     ! Snapshots at selected steps
     if (n == n1) then
        snapFile = 'data/' // trim(runName) // '_snap_Tf4.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     end if

     if (n == n2) then
        snapFile = 'data/' // trim(runName) // '_snap_Tf2.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     end if

     if (n == n3) then
        snapFile = 'data/' // trim(runName) // '_snap_3Tf4.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     end if

     if (n == n4) then
        snapFile = 'data/' // trim(runName) // '_snap_Tf.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     end if

     ! Rotate solution
     x_prev = x_curr
     x_curr = x_next
  end do

  deallocate(x_prev, x_curr, x_next, v0, f)

end program fput


