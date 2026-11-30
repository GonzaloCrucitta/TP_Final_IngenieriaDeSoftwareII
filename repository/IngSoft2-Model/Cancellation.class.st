"
clase cancelacion: Cancela el efecto de una carta permanente a eleccion
"
Class {
	#name : 'Cancellation',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Cancellation class >> create [
	^ self new.
]

{ #category : 'method' }
Cancellation >> assertCanBePlayedOn: aTarget in: aCardManager [

	aCardManager assertIsInPlay: aTarget
]

{ #category : 'method' }
Cancellation >> playedBy: aShip on: aTarget in: aCardManager [

	aCardManager cancel: aTarget.
	aCardManager discard: self
]
