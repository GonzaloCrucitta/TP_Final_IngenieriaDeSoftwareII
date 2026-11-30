Class {
	#name : 'EffectBuilderTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'asserting' }
EffectBuilderTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

self
	should: anErrorBlock
	raise: anErrorClass
	withExceptionDo: [ :error | self assert: (error messageText)
			equals: errorMessage ]. 
	
	
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCanBuildAnAtomicBomb [

	| builder tiles probabilityDice effectAtPosition dices game aCollectionOfPositions |
	aCollectionOfPositions := { 3. 6. 5 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 107 108).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 4 )).
	builder := EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.
	tiles := builder build.
	effectAtPosition := tiles at: 5.
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 1.
	game play.
	self assert: ((game ship: 1) isAt:1).
	self assert: effectAtPosition class equals: AtomicBomb
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCanBuildAnBlackHole [

	| builder tiles probabilityDice effectAtPosition dices game aCollectionOfPositions |
	aCollectionOfPositions := { 3. 6. 5 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 55 108 ).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.
	tiles := builder build.
	effectAtPosition := tiles at: 6.
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 1.
	game play.
	self assert: ((game ship: 1) isAt:3).
	self assert: effectAtPosition class equals: WormHole 
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCanBuildAnCardGiver [

	| builder tiles probabilityDice effectAtPosition dices aCollectionOfPositions |
	aCollectionOfPositions := { 3. 6. 5 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 43 108 ).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.
	tiles := builder build.
	effectAtPosition := tiles at: 5.
	self assert: effectAtPosition class equals: CardGiver 
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCanBuildAnHyperGravity [
	| builder tiles probabilityDice effectAtPosition dices game aCollectionOfPositions |
	aCollectionOfPositions := { 3. 19. 4 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 75 108 ).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.
	tiles := builder build.
	effectAtPosition := tiles at: 4.
	dices at: 1 put: (ChargeDice createWith: #( 3 3 5 )).
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 1.
	game play.
	self assert: effectAtPosition class equals: HyperGravity.
	self assert: ((game ship: 1) isAt: 4).
	game play.
	self assert: ((game ship: 1) isAt: 4).
	game play.
	self assert: ((game ship: 1) isAt: 9).
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCantBeCreatedWithNegativeTiles [

	| aCollectionOfPositions probabilityDice dices |
	aCollectionOfPositions := { -1. 0. 9 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 3 4 5 100).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 1 )).
self
	should:[EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.]
	raise: Error
	withMessageText: 'The game cant have negative tiles'.
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCantBeCreatedWithTilesAt0 [

	| aCollectionOfPositions probabilityDice dices |
	aCollectionOfPositions := { 1. 0. 9 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 3 4 100 ).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 1 )).
self
	should:[EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.]
	raise: Error
	withMessageText: 'The game cant have tiles in the position 0'.
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderCantBeCreatedWithoutAProbabilityDice [

	| aCollectionOfPositions probabilityDice dices |
	aCollectionOfPositions := { 1. 2. 3 } asOrderedCollection.
	probabilityDice := ChargeDice createWith: #( 3 4 10 ).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 1 )).
self
	should:[EffectBuilder
		           createWith: probabilityDice
		           and: aCollectionOfPositions
		           and: dices.]
	raise: Error
	withMessageText: 'the probability dice should have 108 faces'.
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderRespectsTheDistributionOfTheEffects [

	| builder tiles probabilityDice dices classes |
	probabilityDice := ChargeDice createWith: (1 to: 108) asArray.
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 1 )).
	builder := EffectBuilder
		           createWith: probabilityDice
		           and: (1 to: 110) asOrderedCollection
		           and: dices.
	tiles := builder build.
	classes := ((tiles copyFrom: 3 to: 110) collect: [ :effect | effect class ]) asBag.
	self assert: (classes occurrencesOf: NoEffect) equals: 38.
	self assert: (classes occurrencesOf: CardGiver) equals: 10.
	self assert: (classes occurrencesOf: BlackHole) equals: 20.
	self assert: (classes occurrencesOf: HyperGravity) equals: 20.
	self assert: (classes occurrencesOf: MoonWalk) equals: 10.
	self assert: (classes occurrencesOf: HyperJump) equals: 8.
	self assert: (classes occurrencesOf: AtomicBomb) equals: 2
]

{ #category : 'tests' }
EffectBuilderTest >> testEffectBuilderShoudStartBuildingAWormHole [

	| builder tiles chargeDiceOf108Faces dices game aCollectionOfPositions |
	aCollectionOfPositions := { 5. 9. 98 } asOrderedCollection.
	chargeDiceOf108Faces := ChargeDice createWith: #( 3 4 5 108).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 1 )).
	builder := EffectBuilder
		           createWith: chargeDiceOf108Faces
		           and: aCollectionOfPositions
		           and: dices.
	tiles := builder build.
	
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 4 2 2)).
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 1.
	game play.
	self assert: ((game ship: 1) isAt:9).
	self assert: (tiles at: 5) class equals: WormHole.
	self assert: (tiles at: 9) class equals: WormHole.
]
