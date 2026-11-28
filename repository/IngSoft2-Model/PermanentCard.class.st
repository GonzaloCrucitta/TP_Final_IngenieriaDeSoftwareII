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
