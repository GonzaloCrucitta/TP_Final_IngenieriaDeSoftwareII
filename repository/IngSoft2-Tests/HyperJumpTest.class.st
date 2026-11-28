Class {
	#name : 'HyperJumpTest',
	#superclass : 'TestCase',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'accessing - private tests' }
HyperJumpTest >> gameOn: tiles with: dices playedBy: numberOfPlayers [
	^ Game
		  createOn: tiles
		  ofLength: (LightYears of: tiles size * 2) 
		  toPlayWith: dices
		  withARequired: 3
		  andWithThePlayers: numberOfPlayers
		  withRewardDealer: (NoRewardDealer new).
		
		
]

{ #category : 'asserting' }
HyperJumpTest >> should: anErrorBlock raise: anErrorClass withMessageText: errorMessage [
	self
		should: anErrorBlock
		raise: anErrorClass
		withExceptionDo: [ :error |
			self assert: (error messageText) equals: errorMessage ].
]

{ #category : 'tests' }
HyperJumpTest >> testAShipAdvancesWhenTriggersTheEffect [

	| game dices tiles |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 6 put: (HyperJump createWith: { LightYears of: 3 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).

	game := self gameOn: tiles with: dices playedBy: 1.
	self assert: ((game ship: 1) isAt: 1).

	game play.
	self assert: ((game ship: 1) isAt: 7)
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpCanHandleDecimalJumps [

	| game dices tiles |
	tiles := OrderedCollection new.
	10 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 5 put: (HyperJump createWith: { LightYears of: 3 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 4 -1)).

	game := self gameOn: tiles with: dices playedBy: 1.
	game play.
	self assert: ((game ship: 1) isAt: 6). "Ship RealPosition => 6.5"
	game play. "5.5"
	self assert: ((game ship: 1) isAt: 7) "Ship RealPosition => 7.0"
	
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpCanNotBeCreatedWithAnInvaludListOfJumps [
	self
		should: [HyperJump createWith: OrderedCollection new]
		raise: Error
		withMessageText: 'The HyperJump Squares must have a valid list of jumps'.
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpCanReciveSeveralJumpValues [

	| game dices tiles |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 6 put: (HyperJump createWith: { LightYears of: 12. LightYears of: 8. LightYears of: 4 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).

	game := self gameOn: tiles with: dices playedBy: 3.
	game play.
	game play.
	game play.
	self assert: ((game ship: 1) isAt: 1).
	self assert: ((game ship: 2) isAt: 10).
	self assert: ((game ship: 3) isAt: 8)
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpShouldBeCiclical [

	
	| game dices tiles |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 6 put: (HyperJump createWith: { LightYears of: 12. LightYears of: 4 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 -6 -2 30)).

	game := self gameOn: tiles with: dices playedBy: 1.
	game play.
	self assert: ((game ship: 1) isAt: 12).

	game play.
	self assert: ((game ship: 1) isAt: 8).

	game play.
	self assert: ((game ship: 1) isAt: 12)
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpShouldManageFuelCases [

	| game dices tiles |
	tiles := OrderedCollection new.
	11 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 6 put: (HyperJump createWith: { LightYears of: 10 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).

	game := self gameOn: tiles with: dices playedBy: 1.
	game play.
	self assert: ((game ship: 1) isAt: 1)
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpShouldSortTheJumpValues [

	| game dices tiles |
	tiles := OrderedCollection new.
	15 timesRepeat: [ tiles add: (NoEffect create)].
	tiles at: 6 put: (HyperJump createWith: { LightYears of: 12. LightYears of: 4. LightYears of: 8 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).

	game := self gameOn: tiles with: dices playedBy: 3.
	game play.
	game play.
	game play.
	self assert: ((game ship: 1) isAt: 1).
	self assert: ((game ship: 2) isAt: 10).
	self assert: ((game ship: 3) isAt: 8)
]

{ #category : 'tests' }
HyperJumpTest >> testHyperJumpsInParsecsAndInLightYearsMoveTheSameDistance [

	| game dices tiles |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: NoEffect create ].
	tiles at: 6 put: (HyperJump createWith: { Parsecs of: 6. LightYears of: 18 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	game := Game
		        createOn: tiles
		        ofLength: (Parsecs of: 40)
		        toPlayWith: dices
		        withARequired: 3
		        andWithThePlayers: 2
				  withRewardDealer: NoRewardDealer new.
	game play.
	game play.
	self assert: ((game ship: 1) isAt: 9).
	self assert: ((game ship: 2) isAt: 9)
]

{ #category : 'tests' }
HyperJumpTest >> testTheBoardLengthCanBeExpressedInLightYears [

	| game dices tiles |
	tiles := OrderedCollection new.
	20 timesRepeat: [ tiles add: NoEffect create ].
	tiles at: 6 put: (HyperJump createWith: { Parsecs of: 6 }).
	dices := OrderedCollection new.
	dices add: (ChargeDice createWith: #( 5 )).
	game := Game
		        createOn: tiles
		        ofLength: (LightYears of: 120)
		        toPlayWith: dices
		        withARequired: 3
		        andWithThePlayers: 1
				  withRewardDealer: NoRewardDealer new.
	game play.
	self assert: ((game ship: 1) isAt: 9)
]
