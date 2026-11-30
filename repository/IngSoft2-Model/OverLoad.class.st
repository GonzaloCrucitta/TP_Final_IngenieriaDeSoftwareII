"
clase Overload: Reduce el movimiento de una nave a eleccion.
"
Class {
	#name : 'Overload',
	#superclass : 'PermanentCard',
	#instVars : [
		'objetiveShip'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'method' }
Overload >> effectAppliedTo: aShip [

	^ (objetiveShip = aShip) ifTrue: [ -2 ] ifFalse: [ 0 ].
]

{ #category : 'method' }
Overload >> playedBy: aShip on: aTarget in: aCardManager [

	objetiveShip := aTarget.
	aCardManager putInPlay: self
]
