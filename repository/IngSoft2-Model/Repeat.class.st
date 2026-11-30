"
Carta Repeat: 
●	Carta Instantánea
●	Aplica nuevamente el último efecto aplicado en el juego (no importa quién lo haya disparado), pero se debe elegir a qué nave se le aplica ese efecto.
●	Si el casillero no tiene efecto, entonces esta carta no tiene efecto.
●	Si nadie tiró los dados, entonces esta carta no tiene efecto.

"
Class {
	#name : 'Repeat',
	#superclass : 'InstantCard',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Repeat class >> create [

	^ self new
]

{ #category : 'method' }
Repeat >> playedBy: aShip on: aTarget in: aCardManager [

	aCardManager repeatLastEffectOn: aTarget.
	aCardManager discard: self
]
