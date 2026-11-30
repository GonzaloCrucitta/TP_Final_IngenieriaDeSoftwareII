Class {
	#name : 'DistanceTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
DistanceTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [
	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
			self assert: (error messageText) equals: errorMessage ].
]

{ #category : 'running' }
DistanceTest >> testADistanceCanBeComparedWithAnotherInAnotherUnit [

	self assert: ((Parsecs of: 1) isShorterThan: (LightYears of: 6)).
	self assert: ((LightYears of: 9) isLongerThan: (Parsecs of: 1)).
	self deny: ((Parsecs of: 2) isShorterThan: (LightYears of: 6))
]

{ #category : 'running' }
DistanceTest >> testADistanceMustBePositive [
self
		should: [Parsecs of: 0 ]
		raise: Error
		withMessageText: 'The distance must be positive'.
self
		should: [Parsecs of: -1 ]
		raise: Error
		withMessageText: 'The distance must be positive'.		
self
		should: [LightYears of: -3 ]
		raise: Error
		withMessageText: 'The distance must be positive'.

]

{ #category : 'running' }
DistanceTest >> testAParsecIsThreeLightYears [

	self assert: (Parsecs of: 2) inLightYears equals: 6
]

{ #category : 'running' }
DistanceTest >> testDistancesInDifferentUnitsAreEqualWhenTheyMeasureTheSame [

	self assert: ((LightYears of: 6) isEqualTo: (Parsecs of: 2)).
	self deny: ((LightYears of: 6) isEqualTo: (Parsecs of: 3))
]

{ #category : 'running' }
DistanceTest >> testSplittingADistanceGivesTheLengthOfEachPartAndTheNumberOfPartsAJumpCovers [

	| squareLength |
	squareLength := (Parsecs of: 10) splitIn: 4.
	self assert: ((Parsecs of: 5) dividedBy: squareLength) equals: 2.
	self assert: ((LightYears of: 15) dividedBy: squareLength) equals: 2
]

{ #category : 'running' }
DistanceTest >> testThreeLightYearsAreOneParsec [

	self assert: (LightYears of: 9) inParsecs equals: 3
]
