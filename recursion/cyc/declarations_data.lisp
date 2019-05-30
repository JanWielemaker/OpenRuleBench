;;; -*- Mode: LISP; Package: CYC; Syntax: ANSI-Common-Lisp -*-

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Theory Setup
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(CYC-CREATE-NEW-PERMANENT "node-type")
;; (CYC-ASSERT '(#$isa   #$node-type #$FirstOrderCollection) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$isa   #$node-type #$Collection) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$genls #$node-type #$Individual)           #$UniversalVocabularyMt)

(CYC-CREATE-NEW-PERMANENT "par-predicate")
(CYC-ASSERT '(#$isa #$par-predicate #$BinaryPredicate)           #$UniversalVocabularyMt)
(CYC-ASSERT '(#$argIsa #$par-predicate 1 #$node-type) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$argIsa #$par-predicate 2 #$node-type) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$genlPreds #$par-predicate #$conceptuallyRelated) #$UniversalVocabularyMt)

(CYC-CREATE-NEW-PERMANENT "tc-predicate")
(CYC-ASSERT '(#$isa #$tc-predicate #$BinaryPredicate)              #$UniversalVocabularyMt)
(CYC-ASSERT '(#$argIsa #$tc-predicate 1 #$node-type) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$argIsa #$tc-predicate 2 #$node-type) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$genlPreds #$tc-predicate #$conceptuallyRelated)  #$UniversalVocabularyMt)

;; KMG added / replacements

;(CYC-ASSERT '(#$isa #$par-predicate #$AsymmetricBinaryPredicate)    #$UniversalVocabularyMt)
;(CYC-ASSERT '(#$isa #$tc-predicate  #$AntiSymmetricBinaryPredicate) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$isa #$tc-predicate  #$TransitiveBinaryPredicate)    #$UniversalVocabularyMt)

(CYC-ASSERT '(#$genlPreds #$par-predicate #$tc-predicate) #$UniversalVocabularyMt)

;; KMG pragmatics

(CYC-ASSERT '(#$completelyEnumerableCollection #$node-type) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$completeExtentAsserted   #$par-predicate) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$completeExtentEnumerable #$tc-predicate)  #$UniversalVocabularyMt)
(CYC-ASSERT '(#$notAssertible #$tc-predicate) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$backchainForbidden #$par-predicate) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$backchainForbidden #$tc-predicate)  #$UniversalVocabularyMt)
;; these are not so clear ...
(CYC-ASSERT '(#$fanOutArg #$par-predicate 2) #$UniversalVocabularyMt)
(CYC-ASSERT '(#$fanOutArg #$tc-predicate  2) #$UniversalVocabularyMt)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Data
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; create nodes 

(csetq *forward-inference-enabled?* nil)
