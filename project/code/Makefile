FC = gfortran
FFLAGS = -Wall -Wextra -O2 -fcheck=all -fbacktrace

SRC = utility.f90 read_initFile.f90 problemSetup.f90 leapfrog.f90 output.f90 fput.f90
OBJ = $(SRC:.f90=.o)

all: fput

fput: $(OBJ)
	$(FC) $(FFLAGS) -o fput $(OBJ)

%.o: %.f90
	$(FC) $(FFLAGS) -c $<

clean:
	rm -f *.o *.mod fput
