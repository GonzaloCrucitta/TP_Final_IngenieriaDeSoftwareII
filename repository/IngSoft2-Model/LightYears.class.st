"
Clase Lightyear: Es la unidad de medida usada principalmente por hyperjump, 1 parsec equivale a 3 light years.
"
Class {
	#name : 'LightYears',
	#superclass : 'Distance',
	#category : 'IngSoft2-Model',
	#package : 'IngSoft2-Model'
}

{ #category : 'initialization' }
LightYears >> inParsecs [

	^ amount / 3
]
