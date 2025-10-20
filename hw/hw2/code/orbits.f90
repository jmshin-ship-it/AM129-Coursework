! File: Orbits.f90
! Author: Ian May

program orbits
    use utility
    use timestep
    implicit none

    integer :: nSteps, nT
    real(fp) :: tFinal, dt
    real(fp), dimension(2) :: mass
    real(fp), allocatable :: pos(:,:,:), mom(:,:,:)

    ! ===========================
    ! Number of time steps
    ! ===========================
    nSteps = 2000

    ! Allocate arrays: 2 components × 2 particles × nSteps+1
    allocate(pos(2,2,nSteps+1))
    allocate(mom(2,2,nSteps+1))

    ! ===========================
    ! Final time and timestep
    ! ===========================
    tFinal = 50.0_fp
    dt = tFinal / nSteps

    ! ===========================
    ! Set initial conditions
    ! ===========================
    call set_ics(mass, pos, mom)

    ! ===========================
    ! Time-stepping loop
    ! ===========================
    do nT = 1, nSteps
        call take_step(dt, mass, pos(:,:,nT), mom(:,:,nT), &
                       pos(:,:,nT+1), mom(:,:,nT+1))
    end do

    ! ===========================
    ! Write solution to file
    ! ===========================
    call write_data(pos, mom, nSteps)

contains

    ! ===========================
    ! Set initial conditions
    ! ===========================
    subroutine set_ics(mass, pos, mom)
        use utility, only: fp
        real(fp), dimension(2), intent(out) :: mass
        real(fp), dimension(:,:,:), intent(out) :: pos, mom

        ! Particle masses
        mass = (/1.0_fp, 0.01_fp/)

        ! Particle 1 at origin, zero momentum
        pos(:,1,1) = (/0.0_fp, 0.0_fp/)
        mom(:,1,1) = mass(1) * (/0.0_fp, 0.0_fp/)

        ! Particle 2 initial position and momentum
        pos(:,2,1) = (/-1.0_fp, 0.0_fp/)
        mom(:,2,1) = mass(2) * (/0.0_fp, 2.5_fp/)
    end subroutine set_ics

    ! ===========================
    ! Write solution to file
    ! ===========================
    subroutine write_data(pos, mom, nSteps)
        use utility, only: fp
        integer, intent(in) :: nSteps
        real(fp), dimension(:,:,:), intent(in) :: pos, mom
        integer :: nT

        open(unit=20, file="sol.dat", status="replace")

        do nT = 1, nSteps+1
            write(20,*) pos(1,1,nT), pos(2,1,nT), pos(1,2,nT), pos(2,2,nT), &
                        mom(1,1,nT), mom(2,1,nT), mom(1,2,nT), mom(2,2,nT)
        end do

        close(20)
    end subroutine write_data

end program orbits




