"
clase card: Clases que van a modificar el comportamiento del juego
"
Class {
	#name : 'Cards',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Cards class >> create [ 

^self new intialize
]

{ #category : 'method' }
Cards >> alliesOf: aShip [

	^ #()
]

{ #category : 'method' }
Cards >> assertCanBePlayedOn: aTarget in: aCardManager [

	^ self
]

{ #category : 'method' }
Cards >> assertPlayableBy: aShip in: aGame [

	^ self subclassResponsibility
]

{ #category : 'method' }
Cards >> cardInPlay [

	^ self
]

{ #category : 'copying' }
Cards >> copy [
|acard|
	acard:=self class create.
	^acard.
	
]

{ #category : 'method' }
Cards >> effectAppliedTo: aShip [
	^0
]

{ #category : 'method' }
Cards >> playedBy: aShip on: aTarget in: aCardManager [

	^ self subclassResponsibility
]
