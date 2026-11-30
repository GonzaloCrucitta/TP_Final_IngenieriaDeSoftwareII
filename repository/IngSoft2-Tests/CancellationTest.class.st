Class {
	#name : 'CancellationTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'private' }
CancellationTest >> shipBuilder [

	| dices |
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	^ ShipBuilder buildWith: dices
]

{ #category : 'asserting' }
CancellationTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [

self
	should: anErrorBlock
	raise: anErrorClass
	withExceptionDo: [ :error | self assert: (error messageText)
			equals: errorMessage ]. 
]

{ #category : 'as yet unclassified' }
CancellationTest >> testACancellationCanCancelAnOverloadCard [

	| builder ship1 ship2 ship3 cardManager overload cancel |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	cardManager := CardManager create.
	overload := OverLoad create.
	cancel := Cancellation create.
	ship1 addCard: overload.
	ship3 addCard: cancel.
	cardManager apply: overload from: ship1 to: ship2.
	self assert: (cardManager throwEffectsFor: ship2) equals: -2.
	cardManager apply: cancel from: ship3 to: overload.
	self assert: (cardManager throwEffectsFor: ship2) equals: 0
]

{ #category : 'as yet unclassified' }
CancellationTest >> testACancellationCannotBePlayedOnACardThatIsNotInPlayAndIsNotLost [

	| dices builder ship cardManager card cancel |
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := ShipBuilder buildWith: dices.
	ship := builder build.
	cardManager := CardManager create.
	card := Acceleration create.
	cancel := Cancellation create.
	ship addCard: cancel.
	self
		should: [ cardManager apply: cancel from: ship to: card ]
		raise: Error
		withMessageText: 'no card found'.
	ship removeCard: cancel
]

{ #category : 'as yet unclassified' }
CancellationTest >> testACancellationCannotCancelAnInstantCard [

	| dices builder ship1 ship2 cardManager acceleration cancel1 cancel2 |
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := ShipBuilder buildWith: dices.
	ship1 := builder build.
	ship2 := builder build.
	cardManager := CardManager create.
	acceleration := Acceleration create.
	cancel1 := Cancellation create.
	cancel2 := Cancellation create.
	ship1 addCard: acceleration.
	ship1 addCard: cancel1.
	ship2 addCard: cancel2.
	cardManager apply: acceleration from: ship1 to: ship1.
	cardManager apply: cancel1 from: ship1 to: acceleration.
	self
		should: [ cardManager apply: cancel2 from: ship2 to: cancel1 ]
		raise: Error
		withMessageText: 'no card found'
]

{ #category : 'as yet unclassified' }
CancellationTest >> testARepeatAndARedoCannotBeCancelled [

	| builder ship1 ship2 ship3 cardManager repeat redo cancel1 cancel2 |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	cardManager := CardManager create.
	repeat := Repeat create.
	redo := Redo create.
	cancel1 := Cancellation create.
	cancel2 := Cancellation create.
	ship1 addCard: repeat.
	ship1 addCard: redo.
	ship3 addCard: cancel1.
	ship3 addCard: cancel2.
	cardManager apply: repeat from: ship1 to: ship2.
	self
		should: [ cardManager apply: cancel1 from: ship3 to: repeat ]
		raise: Error
		withMessageText: 'no card found'.
	cardManager apply: redo from: ship1 to: ship2.
	self
		should: [ cardManager apply: cancel2 from: ship3 to: redo ]
		raise: Error
		withMessageText: 'no card found'
]

{ #category : 'as yet unclassified' }
CancellationTest >> testCancelationCardCanRevokeACardEffect [
	| dices builder ship1 ship2 cardManager card cardCancel|
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := ShipBuilder buildWith: dices.
	ship1 := builder build.
	ship2 := builder build.
	cardManager := CardManager create .

	card := Acceleration create.
	cardCancel := Cancellation create.
	ship1 addCard: card.
	cardManager apply: card from: ship1 to: ship2.
	self assert: (cardManager throwEffectsFor: ship1) equals: 1.
	ship2 addCard: cardCancel .
	cardManager apply: cardCancel from: ship2 to: card.
	self assert: (cardManager throwEffectsFor: ship1) equals: 0.

]

{ #category : 'as yet unclassified' }
CancellationTest >> testCancellingARedoCancelsTheCardItRepeated [

	| builder ship1 ship2 ship3 cardManager acceleration redo cancel |
	builder := self shipBuilder.
	ship1 := builder build.
	ship2 := builder build.
	ship3 := builder build.
	cardManager := CardManager create.
	acceleration := Acceleration create.
	redo := Redo create.
	cancel := Cancellation create.
	ship1 addCard: acceleration.
	ship2 addCard: redo.
	ship3 addCard: cancel.
	cardManager apply: acceleration from: ship1 to: ship1.
	cardManager apply: redo from: ship2 to: ship2.
	self assert: (cardManager throwEffectsFor: ship1) equals: 2.
	cardManager apply: cancel from: ship3 to: redo.
	self assert: (cardManager throwEffectsFor: ship1) equals: 1
]

{ #category : 'as yet unclassified' }
CancellationTest >> testCantUseACancellationCardWithoutOne [
	| dices builder ship1 ship2 cardManager card cardCancel|
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	builder := ShipBuilder buildWith: dices.
	ship1 := builder build.
	ship2 := builder build.
	cardManager := CardManager create .

	card := Acceleration create.
	cardCancel := Cancellation create.
	ship1 addCard: card.
	ship2 addCard: cardCancel .
	cardManager apply: card from: ship1 to: ship2.
	self assert: (cardManager throwEffectsFor: ship1) equals: 1.

	cardManager apply: cardCancel from: ship2 to: card.
	self assert: (cardManager throwEffectsFor: ship1) equals: 0.
	self should: [ cardManager apply: cardCancel from: ship2 to: card. ]
		raise: Error
		withMessageText: 'The Ship Should have the card to play'.
	

]
