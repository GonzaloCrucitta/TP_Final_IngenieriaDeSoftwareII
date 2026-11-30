"
clase CardManager: Maneja todas las cartas del juego
"
Class {
	#name : 'CardManager',
	#superclass : 'Object',
	#instVars : [
		'activeCards',
		'lastPlayedCard',
		'effectsLog'
	],
	#classInstVars : [
		'lastcard'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
CardManager class >> create [

	^ self createWith: EffectsLog create
]

{ #category : 'creation' }
CardManager class >> createWith: anEffectsLog [

	^ self new initializeWith: anEffectsLog
]

{ #category : 'method' }
CardManager >> alliesOf: aShip [

	| allies |
	allies := OrderedCollection new.
	activeCards do: [ :card | allies addAll: (card alliesOf: aShip) ].
	^ allies
]

{ #category : 'method' }
CardManager >> apply: aCard from: aShip to: aTarget [

	aShip assertHasCard: aCard.
	aCard assertCanBePlayedOn: aTarget in: self.
	aShip removeCard: aCard.
	aCard playedBy: aShip on: aTarget in: self
]

{ #category : 'method' }
CardManager >> assertIsInPlay: aCard [

	(activeCards includes: aCard cardInPlay) ifFalse: [ Error signal: 'no card found' ]
]

{ #category : 'method' }
CardManager >> assertLastCardCanBePlayedOn: aTarget [

	lastPlayedCard assertCanBePlayedOn: aTarget in: self
]

{ #category : 'method' }
CardManager >> assertTheLastCardCanBePlayedBy: aShip in: aGame [

	lastPlayedCard assertPlayableBy: aShip in: aGame
]

{ #category : 'method' }
CardManager >> cancel: aCard [

	activeCards remove: aCard cardInPlay
]

{ #category : 'method' }
CardManager >> discard: anInstantCard [

	lastPlayedCard := anInstantCard copy
]

{ #category : 'initialization' }
CardManager >> initializeWith: anEffectsLog [

	activeCards := OrderedCollection new.
	lastPlayedCard := Nonecard create.
	effectsLog := anEffectsLog
]

{ #category : 'method' }
CardManager >> putInPlay: aPermanentCard [

	activeCards add: aPermanentCard.
	lastPlayedCard := aPermanentCard copy
]

{ #category : 'method' }
CardManager >> repeatLastEffectOn: aTarget [

	effectsLog repeatOn: aTarget
]

{ #category : 'method' }
CardManager >> replayLastCardBy: aShip on: aTarget [

	| replayedCard |
	replayedCard := lastPlayedCard copy.
	replayedCard playedBy: aShip on: aTarget in: self.
	^ replayedCard
]

{ #category : 'method' }
CardManager >> throwEffectsFor: aShip [
	| effects |
	activeCards isEmpty ifTrue: [ ^ 0 ].
	effects := activeCards collect: [ :card | card effectAppliedTo: aShip ].
	^ effects sum 
	
]
