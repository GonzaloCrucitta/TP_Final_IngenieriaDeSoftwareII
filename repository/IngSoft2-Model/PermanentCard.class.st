"
Clase PermanentCard: Carta que se juega y queda en juego hasta ser removida
●	Pueden jugarse únicamente durante el turno de la nave.
●	Una vez utilizadas, permanecen en juego haciendo efecto hasta ser removidas.

"
Class {
	#name : 'PermanentCard',
	#superclass : 'Cards',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'method' }
PermanentCard >> assertPlayableBy: aShip in: aGame [

	aGame assertItIsTheTurnOf: aShip
]
