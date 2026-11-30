"
clase EffectManager: Se encarga de conocer los efectos y de aplicarlos si corresponde.
"
Class {
	#name : 'EffectsManager',
	#superclass : 'Object',
	#instVars : [
		'moveManager',
		'game',
		'actualThrow',
		'effectsLog',
		'tileList'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
EffectsManager class >> createWith: aCollectionOfTilesWithEffects and: aMoveManager [

	^ self
		  createWith: aCollectionOfTilesWithEffects
		  and: aMoveManager
		  andLog: EffectsLog create
]

{ #category : 'creation' }
EffectsManager class >> createWith: aCollectionOfTilesWithEffects and: aMoveManager andLog: anEffectsLog [

	^ self new
		  initializeWith: aCollectionOfTilesWithEffects
		  and: aMoveManager
		  andLog: anEffectsLog
]

{ #category : 'method' }
EffectsManager >> applyAnEffectTo: aShip in: aGame with: playerthrow [

	| effect |
	actualThrow := playerthrow.
	game := aGame.
	effect := tileList at: aShip position.
	effect applyEffectTo: aShip with: self.
	effectsLog register: effect appliedBy: self
]

{ #category : 'method effects' }
EffectsManager >> block: aShip [

	moveManager block: aShip by: 1
]

{ #category : 'method effects' }
EffectsManager >> handleHyperGravityCondition: hyperGravityXValue in: aShip with: hyperGravity [

	actualThrow < hyperGravityXValue
		ifTrue: [ self block: aShip ]
		ifFalse: [
			moveManager move: aShip afterThrowing: actualThrow.
			hyperGravity changeState: (StateInactiveHyperGravity createWith: hyperGravity and: hyperGravityXValue )]
]

{ #category : 'initialize' }
EffectsManager >> initializeWith: aCollectionOfTilesWithEffects and: aMoveManager andLog: anEffectsLog [

	tileList := aCollectionOfTilesWithEffects.
	moveManager := aMoveManager.
	effectsLog := anEffectsLog
]

{ #category : 'method effects' }
EffectsManager >> move: aShip by: jumpSquares [

	moveManager move: aShip by: jumpSquares
]

{ #category : 'method effects' }
EffectsManager >> move: aShip byDistance: aDistance [

	moveManager move: aShip byDistance: aDistance
]

{ #category : 'method effects' }
EffectsManager >> moveAllShipsExcept: ship by: walk [

	game moveAllShipsExcept: ship by: walk
]

{ #category : 'method' }
EffectsManager >> moveToTheExitWormhole: aShip [ 

]

{ #category : 'method effects' }
EffectsManager >> triggerAtomicBomb [
	game moveAllShipsToTheInitialPosition.
]
