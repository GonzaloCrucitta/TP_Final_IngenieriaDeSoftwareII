"
clase FuelPenaltyReward: Recompensa que reduce en 1 la cantidad de combustible de la nave
"
Class {
	#name : 'FuelPenaltyReward',
	#superclass : 'Reward',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
FuelPenaltyReward >> applyTo: aShip [
	aShip consumeFuel: 1
]
