"
Clase InstantCard: Carta que se juega y se descarta
●	Pueden jugarse en cualquier momento (independientemente de si es el turno de la nave o no, pero no se pueden jugar cuando el juego haya finalizado).
●	Tienen efecto sólo en el momento en que se utilizan.

"
Class {
	#name : 'InstantCard',
	#superclass : 'Cards',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'method' }
InstantCard >> assertPlayableBy: aShip in: aGame [

	^ self
]
