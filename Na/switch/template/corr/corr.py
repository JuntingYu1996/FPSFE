import numpy as np
import sys

def readcube(cubefile):
    with open(cubefile) as f:
        lines = f.readlines()

    Natom = int(lines[2].split()[0])
    Nx,ax = int(lines[3].split()[0]),float(lines[3].split()[1])
    Ny,ay = int(lines[4].split()[0]),float(lines[4].split()[2])
    Nz,az = int(lines[5].split()[0]),float(lines[5].split()[3])

    values = []
    for line in lines[6+Natom:]:
        for value in line.split():
            values.append(float(value))
    values = np.array(values).reshape([Nx,Ny,Nz])
    #values = np.array([line.split() for line in lines[6+Natom:]]).reshape([Nx,Ny,Nz])
    return values,(Nx,Ny,Nz),(ax,ay,az)

rhom,N,a = readcube("rhom.cube")
Vm,N,a = readcube("Vm.cube")
rhomw,N,a = readcube("rhomw.cube")
Vmw,N,a = readcube("Vmw.cube")
Vw,N,a = readcube("Vw.cube")
dv = a[0]*a[1]*a[2]

print(0.5*np.sum(rhom*Vm - rhomw*(Vmw-Vw))*dv*627.5)

