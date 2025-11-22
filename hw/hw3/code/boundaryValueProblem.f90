! File: boundaryValueProblem.f90
! Purpose: Solve periodic shifted Poisson problem with spectral method

program boundaryValueProblem
    use utility, only: fp, pi
    use discreteFourierTransform, only: discreteFourierTransform_TransMat, discreteFourierTransform_InvTransMat, matvecprod
    use problemsetup, only: N, outFile, problemsetup_Init, exact_sol, forcing
    implicit none

    ! Problem data
    real(fp) :: dx                             ! Grid point spacing
    real(fp), allocatable :: x(:), k(:)       ! Physical domain, wave domain
    real(fp), allocatable :: u(:), f(:), ft(:) ! Solution, forcing, transformed forcing
    real(fp), allocatable :: T(:, :), Tinv(:, :) ! Transformation matrices
    integer :: i

    ! Report out the selected kind for reals
    print "(' Selected real kind: fp = ',i2)", fp

    ! Read initialization file
    call problemsetup_Init('bvp.init')

    ! Allocate space for all problem data
    call allocate_data()

    !! !! === 2. Set up physical domain
    dx = 2.0_fp * pi / real(N, fp)
    do i=1, N
        x(i) = (i-1)*dx
    end do

    !! !! === 3. Fill in the forcing vector
    do i=1, N
        f(i) = forcing(x(i))
    end do

    !! !! === 4. Fill in k and T
    call discreteFourierTransform_TransMat(x, k, T)

    !! !! === 5. Fill in Tinv
    call discreteFourierTransform_InvTransMat(x, k, Tinv)

    !! !! === 6. Set ft = T*f using matvecprod
    call matvecprod(T, f, ft)

    !! !! === 7. Apply wavenumber scaling (solve (1 - d^2/dx^2) u = f)
    do i=1, N
        ft(i) = ft(i) / (1.0_fp + k(i)**2)
    end do

    !! !! === 8. Set u = Tinv*ft using matvecprod
    call matvecprod(Tinv, ft, u)

    ! Reports the maximum error and writes out the data file
    print *, "Err: ", calculate_error()

    ! Open the output file and write the columns
    call write_data()

    ! Deallocate everything to clean up
    call deallocate_data()

contains

    function calculate_error() result(err)
        implicit none
        real(fp) :: err
        err = 0.0_fp
        do i = 1, N
            err = max(err, abs(u(i) - exact_sol(x(i))))
        end do
    end function calculate_error

    subroutine allocate_data()
        implicit none
        allocate(x(N), k(N), u(N), f(N), ft(N), T(N,N), Tinv(N,N))
    end subroutine allocate_data

    subroutine deallocate_data()
        implicit none
        deallocate(x, k, u, f, ft, T, Tinv)
    end subroutine deallocate_data

    subroutine write_data()
        implicit none
        integer :: i
        print *, 'Writing file: ', outFile
        open(20, file=outFile, status="replace")
        do i=1, N
            write(20, *) x(i), u(i), f(i), ft(i), exact_sol(x(i))
        end do
        close(20)
    end subroutine write_data

end program boundaryValueProblem

