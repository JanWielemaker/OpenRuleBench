== Software ==
* Use last java version 1.6.0_24
* Keyfile
** Request keyfile from www.ontoprise.com
** Put keyfile in ~/ONTOPRISE_LICENSE_HOME/ob_prof_6.1.key.xml
** export ONTOPRISE_LICENSE_HOME~/ONTOPRISE_LICENSE_HOME


== Convert Flogic to ObjectLogic ==
* Programs
** ONTOBROKER_HOME/FloToOblConverter/tools/axioms-converter-gui.sh
** ONTOBROKER_HOME/FloToOblConverter/tools/ontologies-converter-gui.sh
* Example: 
** Flogic     : FORALL X,Y <- sg2(X,Y).skipSendingAnswers
** ObjectLogic: @{options[skipSendingAnswers]} ?- sg2(?X,?Y).


To change Output of OntoBroker please put file benchmark.sh in
  ONTOBROKER_HOME/tools


