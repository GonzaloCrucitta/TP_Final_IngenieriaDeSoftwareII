"
Clase MoveManager: Se encarga de mover correctamente las naves, teniendo en cuenta bloqueos dados por efectos o por falta de combustible
"
Class {
	#name : 'MoveManager',
	#superclass : 'Object',
	#instVars : [
		'cardManager',
		'boardSize',
		'squareLength'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
MoveManager class >> createWith: aBoardSize and: aCardManager [

	self validateBoardSize: aBoardSize.
	^ self
		  createWith: aBoardSize
		  and: aCardManager
		  andLength: (Parsecs of: aBoardSize)
]

{ #category : 'creation' }
MoveManager class >> createWith: aBoardSize and: aCardManager andLength: aBoardLength [

	aCardManager ifNil: [ self error: 'The MoveManager must have a CardManager.' ].
	self validateBoardSize: aBoardSize.
	^ self new
		  initializeWith: aBoardSize
		  and: aCardManager
		  andLength: aBoardLength
]

{ #category : 'creation' }
MoveManager class >> validateBoardSize: aBoardSize [

	aBoardSize < 4 ifTrue: [ self error: 'The BoardSize must be equal or greater than 4 squares.' ]
]

{ #category : 'method' }
MoveManager >> block: aShip by: timeout [

	aShip increaseTimeoutBy: timeout.
]

{ #category : 'accessing' }
MoveManager >> borrowFuelFromAlliesOf: aShip for: steps [

	(cardManager alliesOf: aShip) do: [ :ally |
		(aShip hasFuelFor: steps) ifFalse: [
			ally donatefuel: (aShip fuelNededFor: steps) ship: aShip ] ]
]

{ #category : 'method' }
MoveManager >> handleBlockOf: aShip with: steps [

	((aShip hasFuelFor: steps) or: aShip isBlocked) ifTrue: [ ^ self ].
	self sendBackToTheStart: aShip.
	(cardManager alliesOf: aShip) do: [ :ally | self sendBackToTheStart: ally ]
]

{ #category : 'accessing' }
MoveManager >> handleLaps: aShip [

	| lapsDoneByTheShip |
	aShip position < 1 ifTrue: [ ^ self handleRetreatBelowTheStartOf: aShip ].
	lapsDoneByTheShip := aShip lapsToApplyWith: boardSize.
	lapsDoneByTheShip = 0 ifTrue: [ ^ self ].
	aShip changeLapsBy: lapsDoneByTheShip.
	aShip moveBy: boardSize * lapsDoneByTheShip negated + 1
]

{ #category : 'accessing' }
MoveManager >> handleRetreatBelowTheStartOf: aShip [

	[ aShip position < 1 and: [ (aShip isAtLap: 0) not ] ] whileTrue: [
		aShip changeLapsBy: -1.
		aShip moveBy: boardSize - 1 ].
	aShip position < 1 ifTrue: [ aShip moveToFirstPosition ]
]

{ #category : 'initialize' }
MoveManager >> initializeWith: aBoardSize and: aCardManager andLength: aBoardLength [

	cardManager := aCardManager.
	boardSize := aBoardSize.
	squareLength := aBoardLength splitIn: aBoardSize
]

{ #category : 'method' }
MoveManager >> move: aShip afterThrowing: aThrow [ 
	self move: aShip by: aThrow + (cardManager throwEffectsFor: aShip)
]

{ #category : 'method' }
MoveManager >> move: aShip by: steps [
	self borrowFuelFromAlliesOf: aShip for: steps.
	self handleBlockOf: aShip with: steps.
	aShip attemptToMoveBy: steps.
	self handleLaps: aShip
]

{ #category : 'method' }
MoveManager >> move: aShip byDistance: aDistance [
	self move: aShip by: (aDistance dividedBy: squareLength)
]

{ #category : 'method' }
MoveManager >> resetPosition: aShip [
	aShip moveToFirstPosition
]

{ #category : 'accessing' }
MoveManager >> sendBackToTheStart: aShip [

	aShip isBlocked ifTrue: [ ^ self ].
	aShip increaseTimeoutBy: 2.
	aShip moveToFirstPosition.
	aShip refillFuel
]
