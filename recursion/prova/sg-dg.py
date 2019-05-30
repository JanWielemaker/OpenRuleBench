from gen import *

D = Domain(1, 500)

R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(5000)

R2 = Relation("INSERT INTO sib VALUES", D, D)
R2.Set_Rel_Size(1000)

DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Add_Relations(R2)
DB1.Generate()
DB1.SavePrologGraph("sg_prova_with_cycle_01.sql")


DB2 = Database("testDB2")
DB2.Add_Relations(R1)
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("sg_prova_without_cycle_01.sql")


################################################################################
R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(10000)

R2 = Relation("INSERT INTO sib VALUES", D, D)
R2.Set_Rel_Size(2000)

DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Add_Relations(R2)
DB1.Generate()
DB1.SavePrologGraph("sg_prova_with_cycle_02.sql")


DB2 = Database("testDB2")
DB2.Add_Relations(R1)
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("sg_prova_without_cycle_02.sql")


################################################################################
R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(20000)

R2 = Relation("INSERT INTO sib VALUES", D, D)
R2.Set_Rel_Size(4000)

DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Add_Relations(R2)
DB1.Generate()
DB1.SavePrologGraph("sg_prova_with_cycle_03.sql")

DB2 = Database("testDB2")
DB2.Add_Relations(R1)
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("sg_prova_without_cycle_03.sql")


################################################################################
D = Domain(1, 1000)

R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(5000)

R2 = Relation("INSERT INTO sib VALUES", D, D)
R2.Set_Rel_Size(1000)

DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Add_Relations(R2)

DB1.Generate()
DB1.SavePrologGraph("sg_prova_with_cycle_04.sql")


DB2 = Database("testDB2")
DB2.Add_Relations(R1)
DB2.Add_Relations(R2)

DB2.Generate()
DB2.SaveAcyclicPrologGraph("sg_prova_without_cycle_04.sql")


################################################################################
R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(10000)

R2 = Relation("INSERT INTO sib VALUES", D, D)
R2.Set_Rel_Size(2000)

DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Add_Relations(R2)

DB1.Generate()
DB1.SavePrologGraph("sg_prova_with_cycle_05.sql")


DB2 = Database("testDB2")
DB2.Add_Relations(R1)
DB2.Add_Relations(R2)

DB2.Generate()
DB2.SaveAcyclicPrologGraph("sg_prova_without_cycle_05.sql")

