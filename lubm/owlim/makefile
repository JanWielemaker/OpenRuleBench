all:
	rm -rf data_10_univs
	rm -rf data_50_univs
	mkdir data_10_univs
	mkdir data_50_univs
	cp ../data_owl/University?_*.owl ./data_10_univs/
	cp ../data_owl/University*_*.owl ./data_50_univs/

.phony:
	clean

clean:
	rm -f *.class *~ src/*.class src/*~ 
	rm -rf  ./data_10_univs ./data_50_univs
	
