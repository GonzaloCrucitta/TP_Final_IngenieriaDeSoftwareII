"
clase cancelacion: Cancela el efecto de una carta permanente a eleccion
"
Class {
	#name : 'Cancelation',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Cancelation class >> create [
	^ self new.
]

{ #category : 'method' }
Cancelation >> assertCanBePlayedOn: aTarget in: aCardManager [

	aCardManager assertIsInPlay: aTarget
]

{ #category : 'method' }
Cancelation >> playedBy: aShip on: aTarget in: aCardManager [

	aCardManager cancel: aTarget.
	aCardManager discard: self
]
