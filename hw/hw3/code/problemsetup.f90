! File: problemsetup.f90
! Purpose: Define problem specific information

module problemsetup

    use utility, only : fp, maxFileLen, maxStrLen
    implicit none
    private

    integer, public :: N                                 ! Number of grid points
    character(len=maxStrLen), public :: runName, outFile ! Run name and output file

    public :: problemsetup_Init
    public :: exact_sol
    public :: forcing

contains

    !! !! === 1. Exact solution for the BVP
    function exact_sol(x) result(sol)
        real(fp), intent(in) :: x
        real(fp) :: sol
        sol = exp(sin(x)) - exp(cos(3.0_fp*x))
    end function exact_sol

    !! !! === 2. Forcing function for the BVP
    function forcing(x) result(f)
        real(fp), intent(in) :: x
        real(fp) :: f
        f = exp(sin(x))*(1.0_fp + sin(x) - cos(x)**2) + &
            exp(cos(3.0_fp*x))*(9.0_fp*sin(3.0_fp*x)**2 - 9.0_fp*cos(3.0_fp*x) - 1.0_fp)
    end function forcing

    !! !! === 3. Subroutine: problemsetup_Init
    subroutine problemsetup_Init(inFile)
        implicit none
        character(len=*), intent(in) :: inFile

        ! Default value
        N = 31

        ! Read number of points from file
        N = read_initFileInt(inFile,'num_points')

        ! Set run name and output file
        write(runName,"('sol_',I0.3)") N
        print *, 'Running problem: ', runName
        outFile = 'data/' // trim(runName) // '.dat'
    end subroutine problemsetup_Init

    !! !! === 4. Read integer from file
    function read_initFileInt(inFile,varName) result(varValue)
        implicit none
        character(len=*), intent(in) :: inFile,varName
        integer :: varValue
        integer :: i, openStatus, inputStatus
        integer :: simInitVars
        character(len=maxStrLen) :: simCharVars
        integer :: pos1,pos2

        open(unit=11, file=inFile, status='old', IOSTAT=openStatus, FORM='FORMATTED', ACTION='READ')

        do i=1,maxFileLen
            read(11, FMT=101, IOSTAT=inputStatus) simCharVars
            pos1 = index(simCharVars,varName)
            pos2 = pos1 + len_trim(varName)
            if (pos2 > len_trim(varName)) then
                read(simCharVars(pos2+1:),*) simInitVars
                varValue = simInitVars
            endif
        end do

        close(11)
101     FORMAT(A, 1X, I5)

    end function read_initFileInt

end module problemsetup

