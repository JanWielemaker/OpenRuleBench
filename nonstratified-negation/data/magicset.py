from gen import *
import sys

# get the system List
sysList = []
for arg in sys.argv[1:]:
    sysList.append(arg)

if len(sysList) == 0:
    sys.exit()

D = Domain(1, 1000)
sizes = [10000, 50000, 250000]
filenamePrefix = 'ms_d1000_relsize'

for i in sizes:
    R1 = Relation("h", D, D)
    R2 = Relation("b", D, D)
    R1.Set_Rel_Size(i)
    R2.Set_Rel_Size(i)

    DB = Database("testDB")
    DB.Add_Relations(R1)
    DB.Add_Relations(R2)

    DB.Generate()
    DB.SavePrologGraph(1000, sysList, filenamePrefix+str(i))


################################################################################
D = Domain(1, 5000)
sizes = [100000, 500000]
filenamePrefix = 'ms_d5000_relsize'

for i in sizes:
    R1 = Relation("h", D, D)
    R2 = Relation("b", D, D)
    R1.Set_Rel_Size(i)
    R2.Set_Rel_Size(i)

    DB = Database("testDB")
    DB.Add_Relations(R1)
    DB.Add_Relations(R2)

    DB.Generate()
    DB.SavePrologGraph(5000, sysList, filenamePrefix+str(i))
