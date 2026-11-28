"
clase MaxFuelIncreaseReward: Recompensa que incrementa en 1 la cantidad maxima de combustible de la nave
"
Class {
	#name : 'MaxFuelIncreaseReward',
	#superclass : 'Reward',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
MaxFuelIncreaseReward >> applyTo: aShip [
	aShip changeMaxFuelBy: 1
]
