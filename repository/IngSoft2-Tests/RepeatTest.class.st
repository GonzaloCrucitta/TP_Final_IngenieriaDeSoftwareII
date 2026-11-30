Class {
	#name : 'RepeatTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'running' }
RepeatTest >> testARepeatCardAppliesTheLastEffectToTheChosenShip [

	| dices tiles game ship1 ship2 repeat |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: NoEffect create ].
	tiles at: 10 put: BlackHole create.
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 9 3 )).
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 2.
	ship1 := game ship: 1.
	ship2 := game ship: 2.
	repeat := Repeat create.
	ship2 addCard: repeat.
	game play.
	self assert: (ship1 isAt: 6).
	game play: repeat from: ship2 to: ship1.
	self assert: (ship1 isAt: 2).
	self assert: (ship2 isAt: 1)
]

{ #category : 'running' }
RepeatTest >> testARepeatCardDoesNothingIfNobodyThrewTheDice [

	| dices tiles game ship1 ship2 repeat |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: NoEffect create ].
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 2.
	ship1 := game ship: 1.
	ship2 := game ship: 2.
	repeat := Repeat create.
	ship1 addCard: repeat.
	game play: repeat from: ship1 to: ship2.
	self assert: (ship2 isAt: 1)
]

{ #category : 'running' }
RepeatTest >> testARepeatCardDoesNothingIfTheLastTileHadNoEffect [

	| dices tiles game ship1 ship2 repeat |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: NoEffect create ].
	tiles at: 10 put: BlackHole create.
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 9 3 )).
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 2.
	ship1 := game ship: 1.
	ship2 := game ship: 2.
	repeat := Repeat create.
	ship2 addCard: repeat.
	game play.
	game play.
	self assert: (ship1 isAt: 6).
	game play: repeat from: ship2 to: ship1.
	self assert: (ship1 isAt: 6)
]
