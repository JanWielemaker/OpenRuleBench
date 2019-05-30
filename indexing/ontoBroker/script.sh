export PLUGINS=$ONTOBROKER_HOME/plugins
export OB_CP="."
export OB_CP=$OB_CP:$PLUGINS/slf4j-api-1.6.1.jar
export OB_CP=$OB_CP:$PLUGINS/slf4j-log4j12-1.6.1.jar
export OB_CP=$OB_CP:$PLUGINS/antlr-3.1.1.jar
export OB_CP=$OB_CP:$PLUGINS/com.caucho.hessian_4.0.7.jar
export OB_CP=$OB_CP:$PLUGINS/com.ontoprise.ontobroker.base_6.1.0/ontobroker-base.jar
export OB_CP=$OB_CP:$PLUGINS/com.ontoprise.ontobroker.datamodel_6.1.0/ontobroker-datamodel.jar
export OB_CP=$OB_CP:$PLUGINS/com.ontoprise.ontobroker.objectlogic_6.1.0/ontobroker-objectlogic.jar
export OB_CP=$OB_CP:$PLUGINS/com.ontoprise.ontobroker.util_6.1.0/ontobroker-util.jar
export OB_CP=$OB_CP:$PLUGINS/com.ontoprise.ontobroker.uima_6.1.0/ontobroker-uima.jar
export OB_CP=$OB_CP:$PLUGINS/abdera-i18n-1.1.2.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.commons.codec_1.3.0.v20100518-1140.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.commons.discovery-0.4.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.commons.httpclient_3.1.0.v201005080502.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.log4j_1.2.15.v201005080500.jar
export OB_CP=$OB_CP:$PLUGINS/org.semanticweb.owlapi_3.2.0.v20110114.jar
export OB_CP=$OB_CP:$PLUGINS/org.springframework.core-3.0.4.RELEASE-patch1.jar
export OB_CP=$OB_CP:$PLUGINS/jcl-over-slf4j-1.6.1.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.wvcm_1.0.0.p2.jar
export OB_CP=$OB_CP:$PLUGINS/shiro-core-1.1.0.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.commons.lang_2.4.0.v20081016-1030.jar
export OB_CP=$OB_CP:$PLUGINS/org.apache.commons.collections_3.2.0.v201005080500.jar
export OB_CP=$OB_CP:$PLUGINS/com.ontoprise.ontobroker.kernel_6.1.0/ontobroker-kernel.jar
export OB_CP=$OB_CP:$PLUGINS/jsr166y_0.1.0.jar


rm raw_result.txt
rm *.class

echo Compile MainMemoryUpdate.java
javac -classpath $OB_CP MainMemoryUpdate.java

echo -Xmx = $XMX

scriptDir='../../scripts/'

#echo 50k p1i > raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 50k p1i >> raw_result.txt
#echo 50k pi1 >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 50k pi1 >> raw_result.txt
#echo 50k pii >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 50k pii >> raw_result.txt

#echo 100k p1i >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 100k p1i >> raw_result.txt
#echo 100k pi1 >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 100k pi1 >> raw_result.txt
#echo 100k pii >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 100k pii >> raw_result.txt

#echo 250k p1i >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 250k p1i >> raw_result.txt
#echo 250k pi1 >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 250k pi1 >> raw_result.txt
#echo 250k pii >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 250k pii >> raw_result.txt

#echo 500k p1i >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 500k p1i >> raw_result.txt
#echo 500k pi1 >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 500k pi1 >> raw_result.txt
#echo 500k pii >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 500k pii >> raw_result.txt

#echo 1m p1i >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 1m p1i >> raw_result.txt
#echo 1m pi1 >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 1m pi1 >> raw_result.txt
#echo 1m pii >> raw_result.txt
../../scripts/script.sh raw_result.txt java -Xmx$XMX -cp $OB_CP MainMemoryUpdate 1m pii >> raw_result.txt

python result_convert.py

