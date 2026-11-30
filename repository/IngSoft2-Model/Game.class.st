"
Clase game: Se encarga de mantener el flujo del juego, tirando dados y jugando.
"
Class {
	#name : 'Game',
	#superclass : 'Object',
	#instVars : [
		'ships',
		'setofdices',
		'boardlength',
		'movemanager',
		'lapsToWin',
		'shipbuilder',
		'effectsManager',
		'currentPlayer',
		'cardManager',
		'rewardDealer'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
Game class >> createOn: aCollectionOfTilesWithEffects ofLength: aBoardLength toPlayWith: dices withARequired: numberOfLapsToWin andWithThePlayers: numberOfPlayers [

	^ self
		  createOn: aCollectionOfTilesWithEffects
		  ofLength: aBoardLength
		  toPlayWith: dices
		  withARequired: numberOfLapsToWin
		  andWithThePlayers: numberOfPlayers
		  withRewardDealer: (RewardDealer with: (Dice with: 100))
]

{ #category : 'creation' }
Game class >> createOn: aCollectionOfTilesWithEffects ofLength: aBoardLength toPlayWith: dices withARequired: numberOfLapsToWin andWithThePlayers: numberOfPlayers withRewardDealer: aRewardDealer [

	self validateTiles: aCollectionOfTilesWithEffects dices: dices laps: numberOfLapsToWin players: numberOfPlayers.
	^ self new
		  initializeOn: aCollectionOfTilesWithEffects
		  ofLength: aBoardLength
		  toPlayWith: dices
		  withARequired: numberOfLapsToWin
		  andWithThePlayers: numberOfPlayers
		  withRewardDealer: aRewardDealer
]

{ #category : 'creation' }
Game class >> validateTiles: aCollectionOfTilesWithEffects dices: dices laps: numberOfLapsToWin players: numberOfPlayers [

	numberOfLapsToWin < 1 ifTrue: [ self error: 'The number of laps must be equal or greater than 1' ].
	aCollectionOfTilesWithEffects isEmpty ifTrue: [ self error: 'you cant play without tiles' ].
	numberOfPlayers <= 0 ifTrue: [ self error: 'The Game must be created with at least 1 player.' ].
	dices isEmpty ifTrue: [ Error signal: 'The game cannot be played without dices.' ]
]

{ #category : 'playing' }
Game >> assertItIsTheTurnOf: aShip [

	(ships at: currentPlayer \\ ships size + 1) == aShip ifFalse: [
		Error signal: 'Permanent cards can only be played in your turn ' ]
]

{ #category : 'playing' }
Game >> assertTheGameIsNotOver [

	self hasEnded ifTrue: [ Error signal: 'the game ended' ]
]

{ #category : 'playing' }
Game >> assertTheLastCardCanBePlayedBy: aShip [

	cardManager assertTheLastCardCanBePlayedBy: aShip in: self
]

{ #category : 'playing' }
Game >> giveRewardTo: player [

	rewardDealer giveRewardTo: player
]

{ #category : 'playing' }
Game >> handleRewardsWith: playerthrow and: player [

	self maxThrow = playerthrow ifTrue: [ self giveRewardTo: player ]
]

{ #category : 'playing' }
Game >> hasEnded [

	^ ships anySatisfy: [ :ship | ship isAtLap: lapsToWin ]
]

{ #category : 'initialize' }
Game >> initializeOn: aCollectionOfTilesWithEffects ofLength: aBoardLength toPlayWith: dices withARequired: numberOfLapsToWin andWithThePlayers: numberOfPlayers withRewardDealer: aRewardDealer [
	|effectsLog|
	boardlength := aCollectionOfTilesWithEffects size.
	setofdices := dices.
	lapsToWin := numberOfLapsToWin.
	currentPlayer := 0.
	effectsLog := EffectsLog create.
	cardManager := CardManager createWith: effectsLog.
	movemanager := MoveManager createWith: boardlength and: cardManager andLength: aBoardLength.
	rewardDealer := aRewardDealer.
	
	effectsManager := EffectsManager
	                  createWith: aCollectionOfTilesWithEffects
	                  and: movemanager
	                  andLog: effectsLog.


	shipbuilder := ShipBuilder buildWith: dices.
	ships := OrderedCollection new.
	numberOfPlayers timesRepeat: [ships add: shipbuilder build ]
]

{ #category : 'playing' }
Game >> maxThrow [

	^ setofdices
		            inject: 0
		            into: [ :sum :eachDice | sum + eachDice max ].
]

{ #category : 'playing' }
Game >> moveAllShipsExcept: shipToExclude by: walk [

    ships do: [ :aShip |
        aShip == shipToExclude ifFalse: [
            movemanager move: aShip by: walk
        ].
    ].
]

{ #category : 'playing' }
Game >> moveAllShipsToTheInitialPosition [
	ships do: [:ship | movemanager resetPosition: ship].
]

{ #category : 'playing' }
Game >> play [

	| player playerthrow |
	self assertTheGameIsNotOver.
	currentPlayer := currentPlayer \\ ships size + 1.
	player := ships at: currentPlayer.

	playerthrow := self throwdice.
	self handleRewardsWith: playerthrow and: player.

	movemanager move: player afterThrowing: playerthrow.
	effectsManager applyAnEffectTo: player in: self with: playerthrow
]

{ #category : 'playing' }
Game >> play: aCard from: aShip to: aTarget [

	self assertTheGameIsNotOver.
	aCard assertPlayableBy: aShip in: self.
	cardManager apply: aCard from: aShip to: aTarget
]

{ #category : 'playing' }
Game >> ranking [

	^ (ships copy) sort: [:shipA :shipB | shipA isAheadOf: shipB].
]

{ #category : 'playing' }
Game >> repostFuel [

	| player |
	self assertTheGameIsNotOver .
	currentPlayer := currentPlayer \\ ships size + 1.
	player := ships at: currentPlayer.
	player refillFuel
]

{ #category : 'private - testing' }
Game >> ship:index [

	^ships at:index
]

{ #category : 'playing' }
Game >> throwdice [
^ (setofdices collect: [:each | each roll]) sum.
]

{ #category : 'playing' }
Game >> winner [

	^ ships
		  detect: [ :ship | ship isAtLap: lapsToWin ]
		  ifNone: [ Error signal: 'The game is still being played' ]
]
