module problemSetup

  use utility, only : fp, maxFileLen, maxStrLen, pi
  use read_initFile
  
  implicit none
  private

  integer, public :: nMasses, nSteps
  real (fp), public :: K, alpha, tFinal, dt, C
  character(len=maxStrLen), public :: runName, outFile
  character(len=maxStrLen) :: inFile

  public :: setup_init
  public :: set_ics

contains

  subroutine setup_init()
    implicit none

    ! Get name of input file
    call get_command_argument(1,inFile)
    print *, "Reading from ",inFile
    
    ! Fill in default values
    nMasses = 1
    tFinal = 10*pi
    K = 1.0_fp
    alpha = 0.0_fp
    C = 1.0
    
    ! Read problem settings from the input file
    nMasses = read_initFileInt(infile, 'num_masses')
    alpha = read_initFileReal(infile, 'alpha')
    C = read_initFileReal(infile, 'C')

    !!! ====================== Calculate K, nSteps, and dt here ===============================
        ! Final time is fixed by the project spec
    tFinal = 10.0_fp*pi

    ! Spring constant K = 4 (N+1)^2
    K = 4.0_fp * real(nMasses + 1, fp)**2

    ! Time step from CFL-like condition: dt = C / (2 (N+1))
    dt = C / (2.0_fp * real(nMasses + 1, fp))

    ! Number of time steps and adjust dt to hit tFinal exactly
    nSteps = int(tFinal / dt)
    dt = tFinal / real(nSteps, fp)

    ! Set the name of the run and echo it out
    runName = read_initFileChar(infile, 'run_name')
    print *, 'Running problem: ', runName
    
    ! Set the output file, note that // does string concatenation
    outFile = 'data/' // trim(runName) // '.dat'
  end subroutine setup_init

  !!! ============================= Add set_ics subroutine here ===============================
  subroutine set_ics(x0, v0)
    use utility, only: fp, pi
    implicit none
    real(fp), intent(out) :: x0(:), v0(:)
    integer :: i

    if (size(x0) /= nMasses .or. size(v0) /= nMasses) then
       print *, "Error in set_ics: array sizes do not match nMasses"
       stop
    end if

    do i = 1, nMasses
       x0(i) = 0.0_fp
       v0(i) = sin( real(i, fp) * pi / real(nMasses + 1, fp) )
    end do
  end subroutine set_ics


end module problemSetup
