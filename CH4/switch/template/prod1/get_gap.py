import sys

filei = open(sys.argv[1])
fileo = open("gap",'w')
for line in filei:
    split = line.split()
    time,Em,Ew,Emw,Eb = float(split[1]),float(split[3]),float(split[4]),float(split[5]),float(split[6])
    fileo.write("%.1f\t%f\n"%(time,(Emw-Em-Ew-Eb)*627.5))
    #fileo.write("%f\n"%(Emw-Em-Ew))
filei.close()
fileo.close()
