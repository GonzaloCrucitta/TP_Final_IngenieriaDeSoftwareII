"
clase RewardDealer: Permite implementar recompensas cuando el jugador saca la tirada maxima
"
Class {
	#name : 'RewardDealer',
	#superclass : 'Object',
	#instVars : [
		'rewardDice'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'instance creation' }
RewardDealer class >> with: aDiceOf100Faces [
	aDiceOf100Faces max ~= 100 ifTrue: [
		Error signal: 'The reward dice must have 100 faces' ].
	^ self new initializeWith: aDiceOf100Faces
]

{ #category : 'initialization' }
RewardDealer >> giveRewardTo: aShip [
	| reward |
	reward := rewardDice roll <= 80
		          ifTrue: [ MaxFuelIncreaseReward new ]
		          ifFalse: [ FuelPenaltyReward new ].
	reward applyTo: aShip
]

{ #category : 'initialization' }
RewardDealer >> initializeWith: aDice [
	rewardDice := aDice
]
