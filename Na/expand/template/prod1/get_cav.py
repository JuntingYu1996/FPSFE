import sys

filei = open(sys.argv[1])
fileo = open("cav",'w')
for line in filei:
    split = line.split()
    time,Eb = float(split[1]),float(split[4])
    fileo.write("%.1f\t%f\n"%(time,Eb*627.5))
    #fileo.write("%f\n"%(Emw-Em-Ew))
filei.close()
fileo.close()
