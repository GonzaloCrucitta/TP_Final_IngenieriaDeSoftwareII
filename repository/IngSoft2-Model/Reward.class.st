"
Clase Reward: abstracción de las recompensas posibles usadas por RewardDealer.
"
Class {
	#name : 'Reward',
	#superclass : 'Object',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
Reward >> applyTo: aShip [
	^ self subclassResponsibility
]
