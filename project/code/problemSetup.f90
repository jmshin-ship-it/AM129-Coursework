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
    
    ! Set the name of the run and echo it out
    runName = read_initFileChar(infile, 'run_name')
    print *, 'Running problem: ', runName
    
    ! Set the output file, note that // does string concatenation
    outFile = 'data/' // trim(runName) // '.dat'
  end subroutine setup_init

  !!! ============================= Add set_ics subroutine here ===============================


end module problemSetup
