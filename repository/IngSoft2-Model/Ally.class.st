"
clase ally: Permite elegir una nave aliada a la nave que juega la carta. Ambas naves compartirán el fuel.  
"
Class {
	#name : 'Ally',
	#superclass : 'PermanentCard',
	#instVars : [
		'linkship'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'operations' }
Ally class >> create [
^self new intialize
]

{ #category : 'method' }
Ally >> effectAppliedTo: aShip [
	^0
]

{ #category : 'method' }
Ally >> ifAllyWith:aShip give:fuel [
|donatorship|
linkship detect:[:ship|aShip==ship] ifNone:[^self]. 
donatorship:= (linkship reject: [:unaNave | unaNave = aShip]) at:1.
donatorship donatefuel: fuel ship:aShip.

]

{ #category : 'initialize' }
Ally >> intialize [
linkship:=OrderedCollection new.
]

{ #category : 'method' }
Ally >> linkShip: aShip [
	(linkship size = 2) ifTrue: [Error signal: 'You can only link 2 ships'].
	linkship add:aShip.
]

{ #category : 'method' }
Ally >> playedBy: aShip on: aTarget in: aCardManager [

	self linkShip: aShip.
	self linkShip: aTarget.
	aCardManager putInPlay: self

]
