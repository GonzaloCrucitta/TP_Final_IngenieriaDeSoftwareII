Class {
	#name : 'EffectsLog',
	#superclass : 'Object',
	#instVars : [
		'lastEffect',
		'lastEffectsManager'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
EffectsLog class >> create [

	^ self new initialize
]

{ #category : 'initialization' }
EffectsLog >> initialize [ 
lastEffect := NoEffect create
]

{ #category : 'initialization' }
EffectsLog >> register: anEffect appliedBy: anEffectsManager [

	lastEffect := anEffect.
	lastEffectsManager := anEffectsManager
]

{ #category : 'initialization' }
EffectsLog >> repeatOn: aShip [

	lastEffect applyEffectTo: aShip with: lastEffectsManager
]
