"
Clase NoRewardDealer: Se usa para tests que no necesitan implementar recompensas
"
Class {
	#name : 'NoRewardDealer',
	#superclass : 'RewardDealer',
	#category : 'IngSoft2-Tests',
	#package : 'IngSoft2-Tests'
}

{ #category : 'initialization' }
NoRewardDealer >> giveRewardTo: aShip [

	^ self
]
