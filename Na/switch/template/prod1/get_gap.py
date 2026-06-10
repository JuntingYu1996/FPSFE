import sys

# python get_gap mix.ener ${ion}
filei = open(sys.argv[1])
ion = float(sys.argv[2])
fileo = open("gap",'w')
for line in filei:
    split = line.split()
    time,Ew,Emw,Eb = float(split[1]),float(split[3]),float(split[4]),float(split[5])
    fileo.write("%.1f\t%f\n"%(time,(Emw-ion-Ew-Eb)*627.5))
    #fileo.write("%f\n"%(Emw-Em-Ew))
filei.close()
fileo.close()
