"
clase acceleration: Aumenta la tirada de todas las naves en 1
"
Class {
	#name : 'Acceleration',
	#superclass : 'PermanentCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'method' }
Acceleration >> effectAppliedTo: aShip [
	^1
]

{ #category : 'method' }
Acceleration >> playedBy: aShip on: aTarget in: aCardManager [

	aCardManager putInPlay: self
]
