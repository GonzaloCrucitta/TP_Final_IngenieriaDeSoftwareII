"
clase nonecard: No hace nada 
"
Class {
	#name : 'Nonecard',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Nonecard class >> create [
^ self new
]

{ #category : 'method' }
Nonecard >> playedBy: aShip on: aTarget in: aCardManager [

	^ self
]
