Class {
	#name : 'CardGiverTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'tests' }
CardGiverTest >> testCardGiverCanGiveACardToThePlayer [
	| game dices tiles cardGiver chargeDice card |
	tiles := OrderedCollection new.
	chargeDice:= ChargeDice createWith: #( 4 ).
	cardGiver := CardGiver createWith: chargeDice.
	
	20 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 5 put: (cardGiver).
	dices := OrderedCollection new.
	dices add: chargeDice.

	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 1.
	self assert: ((game ship: 1) isAt: 1).

	game play.
	self assert: ((game ship: 1) isAt: 5).
	card :=cardGiver lastCardGived.
	self assert: card class equals: Overload .
	self shouldnt: [((game ship: 1) removeCard: card)] raise: Error.
]

{ #category : 'tests' }
CardGiverTest >> testCardGiverCanGiveAllTypesOfCards [

	| game dices tiles cardGiver chargeDice card |
	tiles := OrderedCollection new.
	chargeDice := ChargeDice createWith: #( 1 2 3 4 5 6 ).
	cardGiver := CardGiver createWith: chargeDice.

	6 timesRepeat: [ tiles add: NoEffect create ].
	tiles at: 4 put: cardGiver.
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 3 )).

	game := Game
		        createOn: tiles
		        toPlayWith: dices
		        withARequired: 3
		        andWithThePlayers: 6.
	game play.
	card := cardGiver lastCardGived.
	self assert: card class equals: Acceleration.
	(game ship: 1) removeCard: card.

	game play.
	card := cardGiver lastCardGived.
	self assert: card class equals: Ally.
	(game ship: 2) removeCard: card.

	game play.
	card := cardGiver lastCardGived.
	self assert: card class equals: Cancellation.
	(game ship: 3) removeCard: card.

	game play.
	card := cardGiver lastCardGived.
	self assert: card class equals: Overload.
	(game ship: 4) removeCard: card.

	game play.
	card := cardGiver lastCardGived.
	self assert: card class equals: Redo.
	(game ship: 5) removeCard: card.

	game play.
	card := cardGiver lastCardGived.
	self assert: card class equals: Repeat.
	(game ship: 6) removeCard: card
]
