"
Description
--------------------

Platform managing the Pharo specific code of MaterialDesignColors.
"
Class {
	#name : 'MaterialColorPharoPlatform',
	#superclass : 'MaterialColorPlatform',
	#category : 'Material-Design-Colors-Platform-Pharo-Core',
	#package : 'Material-Design-Colors-Platform-Pharo',
	#tag : 'Core'
}

{ #category : 'initialize-release' }
MaterialColorPharoPlatform class >> initialize [
	self register
]

{ #category : 'accessing' }
MaterialColorPharoPlatform >> allSelectorsOf: aClass from: aSymbol [
	"Return the lists of selectors understood by <aClass> and categorized in a protocol named <aSymbol>"

	^ aClass allMethods select: [ :each | (self protocolNameOf: each) = aSymbol ] thenCollect: #selector
]

{ #category : 'testing' }
MaterialColorPharoPlatform >> isPharo [
	^ true
]

{ #category : 'accessing' }
MaterialColorPharoPlatform >> protocolNameOf: aMethod [
	"Answer the protocol of <aMethod> as a Symbol. Pharo 11 and later answer a Protocol, earlier versions a Symbol."

	^ aMethod protocol isSymbol
		ifTrue: [ aMethod protocol ]
		ifFalse: [ aMethod protocol name ]
]
