"
Clase Distance: Representa una abstraccion para medir el tablero en diferentes unidades
"
Class {
	#name : 'Distance',
	#superclass : 'Object',
	#instVars : [
		'amount'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
Distance class >> of: anAmount [
 anAmount > 0 ifFalse: [ self error: 'The distance must be positive' ].
 ^ self new initializeWith: anAmount
]

{ #category : 'initialization' }
Distance >> dividedBy: anotherDistance [

	^ self inParsecs / anotherDistance inParsecs
]

{ #category : 'initialization' }
Distance >> inLightYears [

	^ self inParsecs * 3
]

{ #category : 'initialization' }
Distance >> inParsecs [

	^ self subclassResponsibility
]

{ #category : 'initialization' }
Distance >> initializeWith: anAmount [
	amount:= anAmount
]

{ #category : 'initialization' }
Distance >> isEqualTo: anotherDistance [

	^ self inParsecs = anotherDistance inParsecs
]

{ #category : 'initialization' }
Distance >> isLongerThan: anotherDistance [

	^ self inParsecs > anotherDistance inParsecs
]

{ #category : 'initialization' }
Distance >> isShorterThan: anotherDistance [

	^ self inParsecs < anotherDistance inParsecs
]

{ #category : 'initialization' }
Distance >> splitIn: aNumberOfParts [

	^ Parsecs of: self inParsecs / aNumberOfParts
]
