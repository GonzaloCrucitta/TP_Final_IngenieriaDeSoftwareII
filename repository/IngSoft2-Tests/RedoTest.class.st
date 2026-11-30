Class {
	#name : 'RedoTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'as yet unclassified' }
RedoTest >> shipBuilder [

	| dices |
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	^ ShipBuilder buildWith: dices
]

{ #category : 'as yet unclassified' }
RedoTest >> testARedoAfterACancellationCancelsAnotherCard [

	| dices builder ship1 ship2 ship3 ship4 cardManager acceleration overload cancel redo |
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := ShipBuilder buildWith: dices.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	ship4 := builder build.
	cardManager := CardManager create.
	acceleration := Acceleration create.
	overload := OverLoad create.
	cancel := Cancellation create.
	redo := Redo create.
	ship1 addCard: acceleration.
	ship1 addCard: overload.
	ship2 addCard: cancel.
	ship3 addCard: redo.
	cardManager apply: acceleration from: ship1 to: ship1.
	cardManager apply: overload from: ship1 to: ship4.
	cardManager apply: cancel from: ship2 to: acceleration.
	self assert: (cardManager throwEffectsFor: ship4) equals: -2.
	cardManager apply: redo from: ship3 to: overload.
	self assert: (cardManager throwEffectsFor: ship4) equals: 0
]

{ #category : 'as yet unclassified' }
RedoTest >> testARedoOfARedoRepeatsTheCardTheFirstRedoApplied [

	| builder ship1 ship2 ship3 cardManager acceleration redo1 redo2 |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	cardManager := CardManager create.
	acceleration := Acceleration create.
	redo1 := Redo create.
	redo2 := Redo create.
	ship1 addCard: acceleration.
	ship2 addCard: redo1.
	ship3 addCard: redo2.
	cardManager apply: acceleration from: ship1 to: ship1.
	cardManager apply: redo1 from: ship2 to: ship2.
	cardManager apply: redo2 from: ship3 to: ship3.
	self assert: (cardManager throwEffectsFor: ship1) equals: 3
]

{ #category : 'as yet unclassified' }
RedoTest >> testARedoOfARepeatAppliesTheLastEffectAgain [

	| dices tiles game ship1 ship2 ship3 repeat redo |
	tiles := OrderedCollection new.
	30 timesRepeat: [ tiles add: NoEffect create ].
	tiles at: 16 put: BlackHole create.
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 15 )).
	game := Game createOn: tiles toPlayWith: dices withARequired: 3 andWithThePlayers: 3.
	ship1 := game ship: 1.
	ship2 := game ship: 2.
	ship3 := game ship: 3.
	repeat := Repeat create.
	redo := Redo create.
	ship2 addCard: repeat.
	ship3 addCard: redo.
	game play.
	self assert: (ship1 isAt: 12).
	game play: repeat from: ship2 to: ship1.
	self assert: (ship1 isAt: 8).
	game play: redo from: ship3 to: ship1.
	self assert: (ship1 isAt: 4)
]

{ #category : 'as yet unclassified' }
RedoTest >> testARedoOfAnAccelerationAddsAnotherAcceleration [

	| builder ship1 ship2 cardManager acceleration redo |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	cardManager := CardManager create.
	acceleration := Acceleration create.
	redo := Redo create.
	ship1 addCard: acceleration.
	ship2 addCard: redo.
	cardManager apply: acceleration from: ship1 to: ship1.
	cardManager apply: redo from: ship2 to: ship2.
	self assert: (cardManager throwEffectsFor: ship1) equals: 2
]

{ #category : 'as yet unclassified' }
RedoTest >> testARedoOfAnOverloadCanChooseAnotherTargetShip [

	| builder ship1 ship2 ship3 ship4 cardManager overload redo |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	ship4 := builder build.
	cardManager := CardManager create.
	overload := OverLoad create.
	redo := Redo create.
	ship1 addCard: overload.
	ship2 addCard: redo.
	cardManager apply: overload from: ship1 to: ship3.
	cardManager apply: redo from: ship2 to: ship4.
	self assert: (cardManager throwEffectsFor: ship3) equals: -2.
	self assert: (cardManager throwEffectsFor: ship4) equals: -2
]

{ #category : 'as yet unclassified' }
RedoTest >> testARedoWithoutAPreviousCardDoesNothing [

	| builder ship1 ship2 cardManager redo |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	cardManager := CardManager create.
	redo := Redo create.
	ship1 addCard: redo.
	cardManager apply: redo from: ship1 to: ship2.
	self assert: (cardManager throwEffectsFor: ship2) equals: 0.
	self should: [ ship1 removeCard: redo ] raise: Error
]

{ #category : 'as yet unclassified' }
RedoTest >> testRedoCardCanBeUsedOnAnAllyCard [
	| dices builder ship1 ship2 ship3 ship4 cardManager moveManager aAlly aRedo|
	dices:= OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := ShipBuilder buildWith: dices.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	ship4 := builder build.
	aAlly:=Ally create.
	ship1 addCard: aAlly.
   aRedo:=Redo create.	
	ship3 addCard: aRedo.
	cardManager :=CardManager create.
	cardManager apply: aAlly from: ship1 to: ship2.
	moveManager := MoveManager createWith: 20 and: (cardManager ).
	moveManager move: ship1 by: 15.
	self assert: (ship1 isAt: 16).
	cardManager apply: aRedo from: ship3 to: ship4.
	moveManager := MoveManager createWith: 20 and: (cardManager ).
	moveManager move: ship3 by: 15.
	self assert: (ship3 isAt: 16)
]
