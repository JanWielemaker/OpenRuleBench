from gen import *
import sys

# get the system List
sysList = []
for arg in sys.argv[1:]:
    sysList.append(arg)

if len(sysList) == 0:
    sys.exit()

# generate test data
filenamePrefix = "d1000_relsize"
D = Domain(1, 1000)
sizes = [10000, 50000, 250000]
for i in range(len(sizes)):
    RD1 = Relation("d1", D, D)
    RD2 = Relation("d2", D, D)
    RC2 = Relation("c2", D, D)
    RC3 = Relation("c3", D, D)
    RC4 = Relation("c4", D, D)
    RD1.Set_Rel_Size(sizes[i])
    RD2.Set_Rel_Size(sizes[i])
    RC2.Set_Rel_Size(sizes[i])
    RC3.Set_Rel_Size(sizes[i])
    RC4.Set_Rel_Size(sizes[i])
    DB = Database("testDB")
    DB.Add_Relations(RD1)
    DB.Add_Relations(RD2)
    DB.Add_Relations(RC2)
    DB.Add_Relations(RC3)
    DB.Add_Relations(RC4)
    DB.Generate()
    DB.SavePrologGraph(sysList,filenamePrefix+str(sizes[i]))

