program fput
  use utility                 ! fp, maxStrLen, etc.
  use problemSetup            ! nMasses, nSteps, K, alpha, dt, runName, outFile
  use leapfrog_mod            ! compute_force, leapfrog_step
  use output_mod              ! write_snapshot, append_time_history, append_state
  implicit none

  ! Arrays for solution
  real(fp), allocatable :: x_prev(:), x_curr(:), x_next(:), v0(:), f(:)
  real(fp) :: t
  integer  :: n, mid
  integer  :: n1, n2, n3, n4
  character(len=maxStrLen) :: snapFile
  character(len=maxStrLen) :: stateFile

  ! ==============================
  ! 1. Read simulation parameters
  ! ==============================
  call setup_init()

  ! ===========================
  ! 2. Allocate and set ICs
  ! ===========================
  allocate(x_prev(nMasses), x_curr(nMasses), x_next(nMasses), v0(nMasses), f(nMasses))

  ! x_curr = x^0, v0 = v^0
  call set_ics(x_curr, v0)

  ! Compute f^0 and build x^{-1}
  call compute_force(x_curr, f, nMasses, K, alpha)
  x_prev = x_curr - dt*v0 + 0.5_fp*dt*dt*f

  ! Index of middle mass (works for any nMasses >= 1)
  mid = (nMasses + 1) / 2

  ! Step indices for snapshots (Tf/4, Tf/2, 3Tf/4, Tf)
  n1 =  nSteps        / 4
  n2 =  nSteps        / 2
  n3 = (3*nSteps)     / 4
  n4 =  nSteps

  ! Full-state output file for mode analysis
  stateFile = 'data/' // trim(runName) // '_state.dat'

  ! ===========================
  ! 3. Time-stepping loop
  ! ===========================
  t = 0.0_fp

  do n = 1, nSteps
     ! Advance time
     t = t + dt

     ! Compute x^{n+1} into x_next from x^{n} = x_curr and x^{n-1} = x_prev
     call leapfrog_step(x_prev, x_curr, x_next, nMasses, dt, K, alpha)

     ! Rotate solution: x_prev <- x^n, x_curr <- x^{n+1}
     x_prev = x_curr
     x_curr = x_next

     ! Record time history of middle mass at time t
     call append_time_history(trim(outFile), t, x_curr(mid))

     ! Record full state (all masses) at time t for Fourier-mode analysis
     call append_state(trim(stateFile), t, x_curr, nMasses)

     ! Write snapshots at selected steps
     if (n == n1) then
        snapFile = 'data/' // trim(runName) // '_snap_Tf4.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     else if (n == n2) then
        snapFile = 'data/' // trim(runName) // '_snap_Tf2.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     else if (n == n3) then
        snapFile = 'data/' // trim(runName) // '_snap_3Tf4.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     else if (n == n4) then
        snapFile = 'data/' // trim(runName) // '_snap_Tf.dat'
        call write_snapshot(trim(snapFile), t, x_curr, nMasses)
     end if

  end do

  ! Clean up
  deallocate(x_prev, x_curr, x_next, v0, f)

end program fput


