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
