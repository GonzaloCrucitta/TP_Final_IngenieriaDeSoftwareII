"
Clase Redo: 
	●	No es una carta Instantánea ni Permanente, su naturaleza depende de la última carta que se jugó.
	●	Tiene el mismo efecto que la última carta que se jugó.
	●	Si la carta indica que hay que elegir una nave/ carta, no tiene por qué ser el mismo.
	●	Si la última carta jugada es un REDO, se toma la carta que aplicó efecto debido a ese REDO.

"
Class {
	#name : 'Redo',
	#superclass : 'Cards',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Redo class >> create [
	^ self new
]

{ #category : 'method' }
Redo >> assertCanBePlayedOn: aTarget in: aCardManager [

	aCardManager assertLastCardCanBePlayedOn: aTarget
]

{ #category : 'method' }
Redo >> assertPlayableBy: aShip in: aGame [

	aGame assertTheLastCardCanBePlayedBy: aShip
]

{ #category : 'method' }
Redo >> effectAppliedTo: aShip [
	^0
]

{ #category : 'method' }
Redo >> playedBy: aShip on: aTarget in: aCardManager [

	aCardManager replayLastCardBy: aShip on: aTarget
]
