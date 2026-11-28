Extension { #name : 'Game' }

{ #category : '*IngSoft2-Tests' }
Game class >> createOn: aCollectionOfTilesWithEffects toPlayWith: dices withARequired: numberOfLapsToWin andWithThePlayers: numberOfPlayers [

	self validateTiles: aCollectionOfTilesWithEffects dices: dices laps: numberOfLapsToWin players: numberOfPlayers.
	^ self
		  createOn: aCollectionOfTilesWithEffects
		  ofLength: (Parsecs of: aCollectionOfTilesWithEffects size)
		  toPlayWith: dices
		  withARequired: numberOfLapsToWin
		  andWithThePlayers: numberOfPlayers
		  withRewardDealer: NoRewardDealer new
]
