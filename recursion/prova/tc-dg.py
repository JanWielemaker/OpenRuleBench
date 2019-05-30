from gen import *

D = Domain(1, 1000)

R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(50000)
DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Generate()
DB1.SavePrologGraph("tc_prova_with_cycle_01.sql")

R2 = Relation("INSERT INTO par VALUES", D, D)
R2.Set_Rel_Size(50000)
DB2 = Database("testDB2")
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("tc_prova_without_cycle_01.sql")

################################################################################
R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(250000)
DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Generate()
DB1.SavePrologGraph("tc_prova_with_cycle_02.sql")

R2 = Relation("INSERT INTO par VALUES", D, D)
R2.Set_Rel_Size(250000)
DB2 = Database("testDB2")
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("tc_prova_without_cycle_02.sql")

################################################################################
R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(500000)
DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Generate()
DB1.SavePrologGraph("tc_prova_with_cycle_03.sql")

R2 = Relation("INSERT INTO par VALUES", D, D)
R2.Set_Rel_Size(500000)
DB2 = Database("testDB2")
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("tc_prova_without_cycle_03.sql")

################################################################################
D = Domain(1, 2000)

R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(500000)
DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Generate()
DB1.SavePrologGraph("tc_prova_with_cycle_04.sql")

R2 = Relation("INSERT INTO par VALUES", D, D)
R2.Set_Rel_Size(500000)
DB2 = Database("testDB2")
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("tc_prova_without_cycle_04.sql")

################################################################################
R1 = Relation("INSERT INTO par VALUES", D, D)
R1.Set_Rel_Size(1000000)
DB1 = Database("testDB1")
DB1.Add_Relations(R1)
DB1.Generate()
DB1.SavePrologGraph("tc_prova_with_cycle_05.sql")

R2 = Relation("INSERT INTO par VALUES", D, D)
R2.Set_Rel_Size(1000000)
DB2 = Database("testDB2")
DB2.Add_Relations(R2)
DB2.Generate()
DB2.SaveAcyclicPrologGraph("tc_prova_without_cycle_05.sql")


