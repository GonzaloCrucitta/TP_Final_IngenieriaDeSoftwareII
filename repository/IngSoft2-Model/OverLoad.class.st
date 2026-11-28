"
clase Overload: Reduce el movimiento de una nave a eleccion.
"
Class {
	#name : 'OverLoad',
	#superclass : 'PermanentCard',
	#instVars : [
		'objetiveShip'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
OverLoad class >> create [

	^ self new
]

{ #category : 'method' }
OverLoad >> effectAppliedTo: aShip [

	^ (objetiveShip = aShip) ifTrue: [ -2 ] ifFalse: [ 0 ].
]

{ #category : 'method' }
OverLoad >> playedBy: aShip on: aTarget in: aCardManager [

	objetiveShip := aTarget.
	aCardManager putInPlay: self
]
