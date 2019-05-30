echo 'TIMEOUT limit is not set for indexing test for jena'
echo 'It usually finishes the tests fast'

javac Test.java
java Test > /dev/null
