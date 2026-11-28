"
clase EffectBuilder: Recibe un dado de 108 caras (para mantener las probabilidades dadas por la catedra), un array de posiciones para llenar con efectos en base a la probabilidad que reciba del dado de 108 caras y un array de dados a usar en el juego real para los efectos que necesitan usarlos.
"
Class {
	#name : 'EffectBuilder',
	#superclass : 'Object',
	#instVars : [
		'collectionOfEffects',
		'realDices',
		'diceOf100Faces',
		'tiles'
	],
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'creation' }
EffectBuilder class >> createWith: aDiceOf108Faces and: aCollectionOfPositions and: dicesToUse [
	self validateTiles: aCollectionOfPositions.
	self validateTheProbabilityDice: aDiceOf108Faces .
	^ self new
		  initializeWith: aDiceOf108Faces
		  and: aCollectionOfPositions
		  and: dicesToUse
]

{ #category : 'as yet unclassified' }
EffectBuilder class >> validateTheProbabilityDice: aProbabilityDice [

	aProbabilityDice max ~= 108 ifTrue: [ Error signal: 'the probability dice should have 108 faces' ]
]

{ #category : 'as yet unclassified' }
EffectBuilder class >> validateTiles: aCollectionOfPositions [ 
	(aCollectionOfPositions anySatisfy: [:tile | tile < 0]) ifTrue: [
        Error signal: 'The game cant have negative tiles'
    ].
	(aCollectionOfPositions anySatisfy: [:tile | tile = 0]) ifTrue: [
        Error signal: 'The game cant have tiles in the position 0'
    ].
]

{ #category : 'building' }
EffectBuilder >> build [
	| numberOfTiles diference otherTiles |
	numberOfTiles := tiles max +1.
	
	collectionOfEffects := (1 to: numberOfTiles ) collect: [:tile |NoEffect create].
	
	diference := tiles second - tiles first.
	
	collectionOfEffects at: (tiles first) put: (WormHole createWith: diference).
	collectionOfEffects at: (tiles second) put: (WormHole createWith: diference negated).
	
	otherTiles := tiles allButFirst: 2.
	otherTiles do: [:tile |
		collectionOfEffects at: (tile ) put: self randomEffect
	].
	^ collectionOfEffects asOrderedCollection.
]

{ #category : 'building' }
EffectBuilder >> buildAtomicBombwith: prob [

	prob > 106 ifTrue: [ ^ AtomicBomb create ].
	^nil.
]

{ #category : 'building' }
EffectBuilder >> buildBlackHolewith: prob [

	prob > 48 ifTrue: [ ^ BlackHole create ].
	^nil.
]

{ #category : 'building' }
EffectBuilder >> buildCardDealerwith: prob [

	prob > 38 ifTrue: [ ^ CardGiver createWith: (Dice with: 5) ].
	^nil.
]

{ #category : 'building' }
EffectBuilder >> buildHyperGravitywith: prob [

	prob > 68 ifTrue: [ ^ HyperGravity createWith: self throwRealDices ].
	^ nil
]

{ #category : 'building' }
EffectBuilder >> buildHyperJumpwith: prob [

	| listOfJumps |
	listOfJumps := OrderedCollection new.
	listOfJumps add: (Parsecs of: self throwRealDices).
	listOfJumps add: (Parsecs of: self throwRealDices).
	listOfJumps add: (Parsecs of: self throwRealDices).
	prob > 98 ifTrue: [ ^ HyperJump createWith: listOfJumps ].
	^ nil
]

{ #category : 'building' }
EffectBuilder >> buildMoonWalkwith: prob [

	prob > 88 ifTrue: [ ^ MoonWalk  createWith: self throwRealDices ].
	^ nil
]

{ #category : 'building' }
EffectBuilder >> buildNoEffectwith: prob [

	prob > 0 ifTrue: [ ^ NoEffect create ].
	^nil.
]

{ #category : 'initialization' }
EffectBuilder >> initializeWith: aDiceOf100Faces and: aCollectionOfPositions and: dicesToUse [

	collectionOfEffects := OrderedCollection new.
	diceOf100Faces := aDiceOf100Faces.
	realDices := dicesToUse.
	tiles := aCollectionOfPositions.
]

{ #category : 'method' }
EffectBuilder >> randomEffect [

	| effectBuilders probability position |
	position := 0.
	probability := diceOf100Faces roll.
	effectBuilders := {
		                  (self buildAtomicBombwith: probability).
		                  (self buildHyperJumpwith: probability).
		                  (self buildMoonWalkwith: probability).
		                  (self buildHyperGravitywith: probability).
		                  (self buildBlackHolewith: probability).
								(self buildCardDealerwith: probability).
		                  (self buildNoEffectwith: probability) }.
	^ effectBuilders detect: [ :block | block value notNil ]
]

{ #category : 'method' }
EffectBuilder >> randomEffectAt: position [

	| effectBuilders probability |
	probability := diceOf100Faces roll.
	effectBuilders := {
		                  (self buildAtomicBombAt: position with: probability).
		                  (self buildHyperJumpAt: position with: probability).
		                  (self buildMoonWalkAt: position with: probability).
		                  (self buildHyperGravityAt: position with: probability).
		                  (self buildBlackHoleAt: position with: probability).
		                  (self buildNoEffectAt: position with: probability) }.
	^ effectBuilders detect: [ :block | block value notNil ]
]

{ #category : 'accessing' }
EffectBuilder >> throwRealDices [

	| totalThrow |
	totalThrow := realDices 
		              inject: 0
		              into: [ :sum :eachDice | sum + eachDice roll ].
	^ totalThrow
]
