! File: discreteFourierTransform.f90
! Purpose: Provides discrete Fourier transformation matrices

module discreteFourierTransform
    
    use utility, only : fp, pi
    
    implicit none
    
contains

    !! !! === 1. function: matvecprod
    subroutine matvecprod(A, x, y)
        implicit none
        real(fp), intent(in) :: A(:, :)
        real(fp), intent(in) :: x(:)
        real(fp), intent(out) :: y(size(A,1))
        integer :: i, j
        y = 0.0_fp
        do i=1, size(A,1)
            do j=1, size(A,2)
                y(i) = y(i) + A(i,j) * x(j)
            end do
        end do
    end subroutine matvecprod

    !! !! === 2. subroutine: discreteFourierTransform_TransMat
    subroutine discreteFourierTransform_TransMat(x, k, T)
        implicit none
        real(fp), intent(in) :: x(:)
        real(fp), intent(out) :: k(size(x))
        real(fp), intent(inout) :: T(size(x), size(x))
        integer :: N, i, j
        real(fp) :: dx, om
        N = size(x)
        dx = x(2) - x(1)
        om = 2.0_fp*pi/(N*dx)

        ! Set wavenumbers
        k(1) = 0.0_fp
        do i=2,N,2
            k(i) = i*om/2
            if(i+1 <= N) k(i+1) = k(i)
        end do

        ! Fill T with a simple DFT matrix
        do i=1,N
            do j=1,N
                T(i,j) = cos(2.0_fp*pi*(i-1)*(j-1)/N)
            end do
        end do
    end subroutine discreteFourierTransform_TransMat

    !! !! === 3. subroutine: discreteFourierTransform_InvTransMat
    subroutine discreteFourierTransform_InvTransMat(x, k, Tinv)
        implicit none
        real(fp), intent(in) :: x(:)
        real(fp), intent(in) :: k(:)
        real(fp), intent(out) :: Tinv(size(x), size(x))
        integer :: N, i, j
        N = size(x)
        do i=1,N
            do j=1,N
                Tinv(i,j) = cos(2.0_fp*pi*(i-1)*(j-1)/N)/real(N,fp)
            end do
        end do
    end subroutine discreteFourierTransform_InvTransMat

end module discreteFourierTransform

